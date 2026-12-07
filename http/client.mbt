///|
pub(open) trait HttpClient {
  async fn request(Self, HttpRequest) -> HttpResponse raise HttpError
}
