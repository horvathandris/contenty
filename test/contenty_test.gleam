import contenty
import gleam/dict
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn parse_ok__test() {
  let tests = [
    #("application/json", #("application", "json", dict.new())),
    #("text/plain; charset=utf-8", #(
      "text",
      "plain",
      dict.from_list([#("charset", "utf-8")]),
    )),
    #("text/html; charset=ISO-8859-1", #(
      "text",
      "html",
      dict.from_list([#("charset", "ISO-8859-1")]),
    )),
    #("application/xml; version=1.0", #(
      "application",
      "xml",
      dict.from_list([#("version", "1.0")]),
    )),
    #("multipart/form-data; boundary=----WebKitFormBoundary7MA4YWxkTrZu0gW", #(
      "multipart",
      "form-data",
      dict.from_list([#("boundary", "----WebKitFormBoundary7MA4YWxkTrZu0gW")]),
    )),
    #("application/x-www-form-urlencoded", #(
      "application",
      "x-www-form-urlencoded",
      dict.new(),
    )),
    #("image/png", #("image", "png", dict.new())),
    #("audio/mpeg", #("audio", "mpeg", dict.new())),
    #("video/mp4", #("video", "mp4", dict.new())),
    #("application/ld+json; profile=\"https://example.com/schema\"", #(
      "application",
      "ld+json",
      dict.from_list([#("profile", "\"https://example.com/schema\"")]),
    )),
    #("application/vnd.api+json", #("application", "vnd.api+json", dict.new())),
    #("application/pdf", #("application", "pdf", dict.new())),
    #("text/csv; delimiter=comma", #(
      "text",
      "csv",
      dict.from_list([#("delimiter", "comma")]),
    )),
    #("text/css", #("text", "css", dict.new())),
    #("application/javascript; charset=utf-8", #(
      "application",
      "javascript",
      dict.from_list([#("charset", "utf-8")]),
    )),
    #("application/octet-stream", #("application", "octet-stream", dict.new())),
    #("text/HTML ; Charset=UTF-8", #(
      "text",
      "html",
      dict.from_list([#("charset", "UTF-8")]),
    )),
    #("Application/JSON ; Charset=UTF-8", #(
      "application",
      "json",
      dict.from_list([#("charset", "UTF-8")]),
    )),
    #("application/json; foo; bar=baz", #(
      "application",
      "json",
      dict.from_list([#("bar", "baz")]),
    )),
    #("application/json; charset=utf-8; version=2", #(
      "application",
      "json",
      dict.from_list([#("charset", "utf-8"), #("version", "2")]),
    )),
    #("application/json; charset", #("application", "json", dict.new())),
    #("application/json;", #("application", "json", dict.new())),
    #("application/json; charset=utf-8; charset=latin1", #(
      "application",
      "json",
      dict.from_list([#("charset", "latin1")]),
    )),
    #("text/html; =utf-8", #("text", "html", dict.new())),
  ]

  use #(input, #(exp_type, exp_subtype, exp_params)) <- list.each(tests)

  let content_type =
    contenty.parse(input)
    |> should.be_ok

  contenty.mime_type(content_type)
  |> should.equal(exp_type)

  contenty.mime_subtype(content_type)
  |> should.equal(exp_subtype)

  contenty.params(content_type)
  |> should.equal(exp_params)
}

pub fn parse_error__test() {
  let tests = [
    "",
    "application",
    "text/",
    "/json",
    "applicationjson",
    "application//json",
  ]

  use content_type <- list.each(tests)

  contenty.parse(content_type)
  |> should.be_error
}

pub fn to_string__test() {
  let assert Ok(content_type) =
    contenty.new("text", "html", dict.from_list([#("charset", "UTF-8")]))

  contenty.to_string(content_type)
  |> should.equal("text/html; charset=UTF-8")
}
