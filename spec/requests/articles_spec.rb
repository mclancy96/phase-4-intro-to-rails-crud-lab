require 'rails_helper'

describe "Articles CRUD", type: :request do
  let!(:article) { Article.create(title: "Test Article", body: "Test body") }

  it "creates an article and increases count" do
    expect {
      post "/articles", params: { article: { title: "New", body: "Body" } }
    }.to change(Article, :count).by(1)
  end

  it "shows an article and displays the title" do
    get "/articles/#{article.id}"
    expect(response.body).to include("Test Article")
  end

  it "edits and updates an article" do
    patch "/articles/#{article.id}", params: { article: { title: "Updated" } }
    expect(article.reload.title).to eq("Updated")
  end

  it "deletes an article and reduces count" do
    expect {
      delete "/articles/#{article.id}"
    }.to change(Article, :count).by(-1)
  end
end
