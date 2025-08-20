require 'rails_helper'

RSpec.describe "Articles CRUD", type: :request do
  let!(:article) { Article.create(title: "Test Article", body: "Test body") }

  describe "POST /articles" do
    it "creates an article and increases count, then redirects to show page" do
      expect {
        post "/articles", params: { article: { title: "New", body: "Body" } }
      }.to change(Article, :count).by(1)
      expect(response).to have_http_status(:redirect)
      follow_redirect!
      expect(response.body).to include("New")
    end

    it "does not create article with invalid params" do
      expect {
        post "/articles", params: { article: { title: "", body: "" } }
      }.not_to change(Article, :count)
      expect(response).to have_http_status(:unprocessable_entity).or have_http_status(:ok)
      expect(response.body).to include("error").or include("can't be blank").or include("prohibited this article from being saved")
    end
  end

  describe "GET /articles/:id" do
    it "shows an article and displays the title and body" do
      get "/articles/#{article.id}"
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Test Article")
      expect(response.body).to include("Test body")
    end
  end

  describe "PATCH /articles/:id" do
    it "edits and updates an article, then redirects to show page" do
      patch "/articles/#{article.id}", params: { article: { title: "Updated" } }
      expect(response).to have_http_status(:redirect)
      follow_redirect!
      expect(response.body).to include("Updated")
      expect(article.reload.title).to eq("Updated")
    end

    it "does not update with invalid params" do
      patch "/articles/#{article.id}", params: { article: { title: "" } }
      expect(response).to have_http_status(:unprocessable_entity).or have_http_status(:ok)
      expect(response.body).to include("error").or include("can't be blank").or include("prohibited this article from being saved")
      expect(article.reload.title).to eq("Test Article")
    end
  end

  describe "DELETE /articles/:id" do
    it "deletes an article and reduces count, then redirects to index" do
      expect {
        delete "/articles/#{article.id}"
      }.to change(Article, :count).by(-1)
      expect(response).to have_http_status(:redirect)
      follow_redirect!
      expect(response.body).to include("Articles").or include("Listing Articles")
    end
  end
end
