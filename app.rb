# Ruby Sinatra forum app (build variant 3)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-forum-123"

ITEMS = []

get "/forums" do
  ITEMS.join("\n")
end

post "/forums" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
