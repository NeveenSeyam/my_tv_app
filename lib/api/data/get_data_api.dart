import '../api_urls.dart';
import '../base_dio_api.dart';

class GetDataAPi extends BaseDioApi {
  GetDataAPi() : super(ApiUrls.data);

  @override
  body() {
    return {};
  }

  Future fetch() async {
    final response = await getRequest();
    return response;
  }
}
