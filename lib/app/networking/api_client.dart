import 'dart:io';

import 'package:dio/dio.dart';
import 'package:e_messenger/app/networking/app_intercepter.dart';
import 'package:e_messenger/app/response_model/add_image_response/add_image_response.dart';
import 'package:e_messenger/app/response_model/fee_response/fee_response.dart';
import 'package:e_messenger/app/response_model/inbox_homeSc_response/inbox_home_response.dart';
import 'package:e_messenger/app/response_model/last_time_response/last_time_response.dart';
import 'package:e_messenger/app/response_model/login_response/login_response.dart';
import 'package:e_messenger/app/response_model/noticeBoard_response/noticeBoard_response.dart';
import 'package:e_messenger/app/response_model/open_msg_response/open_msg_response.dart';
import 'package:e_messenger/app/response_model/otp_response/otp_response.dart';
import 'package:e_messenger/app/response_model/profile_response/profile_response.dart';
import 'package:e_messenger/app/response_model/seen_msg_response/seen_msg_response.dart';
import 'package:e_messenger/app/response_model/staredmsg_home_response/staredMsg_home_response.dart';
import 'package:e_messenger/app/response_model/student_update_status_viewId/update_status_viewId.dart';
import 'package:e_messenger/app/response_model/support_response/support_response.dart';
import 'package:e_messenger/app/response_model/support_send_response/support_send_response.dart';
import 'package:e_messenger/app/response_model/update_fcm_response/update_fcm_response.dart';
import 'package:e_messenger/app/response_model/welcome_msg_response/welcome_msg_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:retrofit/retrofit.dart';

import '../response_model/get_individual_message_response/get_individual_message_response.dart';
import '../response_model/get_message_response/get_message_response.dart';
import '../response_model/search_response/search_response.dart';
import '../response_model/send_msg_response/send_msg_response.dart';
import '../response_model/send_reply_response/send_reply_response.dart';

part 'api_client.g.dart';

// @RestApi(baseUrl: 'http://206.189.130.102:3550/api')
@RestApi(baseUrl: 'https://apps.actindore.com/api')
abstract class ApiClient {
  factory ApiClient() {
    Dio dio = Dio();
    dio.options = BaseOptions(
        receiveTimeout: const Duration(milliseconds: 30000),
        connectTimeout: const Duration(milliseconds: 30000),
        contentType: "application/json");
    // dio.options.headers['appVersion'] = Utility.appBuildNumber;
    // dio.options.headers['deviceType'] = Platform.isAndroid ? "android" : "ios";
    // dio.options.headers['deviceId'] = Utility.deviceId;

    dio.interceptors.add(PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseBody: true,
        responseHeader: true));
    dio.interceptors.addAll({AppInterceptors(dio)});
    return _ApiClient(dio);
  }

  @POST('/parents/otp')
  Future<LoginResponse> loginApi(@Body() Map<String, dynamic> body);

  @POST('/parents/otp-verify')
  Future<OtpResponse> otpVerifyApi(@Body() Map<String, dynamic> body);

  @POST('/parents/updateFcmToken')
  Future<UpdateFcmTokenResponse> tokenUpdateApi(@Body() Map<String, dynamic> body);

  @PUT('/parents/update_data')
  Future<LastTimeUpdateResponse> updateLastTime(@Body() Map<String, dynamic> body);

/*  @GET("/notice/getNoticeBoardDetail")
  Future<NoticeBoardResponse> getNoticeBoardDataApi(@Header("Authorization") String token);*/

  @GET("/notice/getNoticeBoardDetails")
  Future<NoticeBoardResponse> getNoticeBoardDataApi(
      @Query("mobilenumber") String mobileNumber, @Header("Authorization") String token);

  @GET("/combine/getCombineHomePageDetail/{scName}/{mobileNumber}")
  Future<WelcomeMsgResponse> getWelcomeMsgDataApi(@Path("scName") String scName,
      @Path("mobileNumber") String mobileNumber, @Header("Authorization") String token);

  @GET("/msg/{mobile_no}")
  Future<InboxResponse> getInboxMsgApi(
      @Path("mobile_no") String mobileNo, @Header("Authorization") String token);

  @PUT('/msg/seenStatusUpdateMsgDetail/{sent_msg_id}')
  Future<SeenMSgResponse> seenMsgUpdate(@Path("sent_msg_id") String messageId,
      @Body() Map<String, dynamic> body, @Header("Authorization") String token);

  @PUT('/msg/staredStatusUpdateMsgDetail/{sent_msg_id}')
  Future<StarredMsgResponse> updateStarredMsg(@Path("sent_msg_id") String messageId,
      @Body() Map<String, dynamic> body, @Header("Authorization") String token);

  @GET("/combine/getRelatedProfile")
  Future<ProfileResponse> getProfileIDs(
      @Query("mobilenumber") String mobileNumber, @Header("Authorization") String token);

  @GET("/pages/getAppPageDetail")
  Future<SupportResponse> supportTermApi(@Header("Authorization") String token);

  @GET("/fees/getFeesDetail")
  Future<FeeResponse> getFeeDetails(
      @Query("mobilenumber") String mobileNumber, @Header("Authorization") String token);

  @GET("/msg/get_single_mst_msg_by_msg_ids")
  Future<OpenMsgResponse> openMsgDetail(@Query("msg_id") String msgId,
      @Query("sended_msg_id") String messageId, @Header("Authorization") String token);

  @GET("/msg/reply-messages")
  Future<dynamic> replyMsg(@Query("msg_id") String msgId,
      @Query("sended_msg_id") String messageId, @Header("Authorization") String token);

  @POST('/combine/updateStudentTabStatus')
  Future<ViewIdUpdateStatusResponse> updateStudentStatusApi(
      @Body() Map<String, dynamic> body, @Header("Authorization") String token);

  @POST('/v1/admin/imageUpload_Use/imageUpload')
  @MultiPart()
  Future<AddImageResponse> addImageApi(
    @Part(name: "file") File image,
  );
  @POST('/v1/admin/pdfUpload_Use/pdfUpload')
  @MultiPart()
  Future<AddImageResponse> addDoc$PdfApi(
    @Part(name: "file") File image,
  );

  @GET("/msg/getSearchDetail")
  Future<SearchResponse> getSearchDetail(
    @Query("mobile") String mobile,
    @Query("searchquery") String searchquery,
    @Header("Authorization") String token,
  );

  @POST("/msg/insertRepliedMessageAndBodies")
  Future<SendResponse> sendReply(
    @Body() Map<String, dynamic> body,
    @Header("Authorization") String authorization,
  );

  @POST("/chat/send_chat_msg")
  Future<SendMessageResponse> sendMsg(
    @Body() Map<String, dynamic> body,
    @Header("Authorization") String authorization,
  );

  @GET("/chat/get_group_chat_message")
  Future<GetMessageResponse> getGroupChatMessage(
    @Query("groupId") int groupId, // Query parameter
    @Header("Authorization") String token, // Authorization header
  );

  @POST("/chat/send_chat_msg_individuals")
  Future<SendMessageResponse> sendIndiviMsg(
    @Body() Map<String, dynamic> body,
    @Header("Authorization") String authorization,
  );

  @GET("/chat/get_individual_chat_messages")
  Future<GetIndividualMessageResponse> getIndividualChatMessages(
    @Query("msg_id") int msgId,
    @Query("student_main_id") int studentMainId,
    @Header("Authorization") String authorization,
  );

  @POST("/supports/add_support")
  Future<HttpResponse<SupportSendResponse>> sendSupport(
    @Body() Map<String, dynamic> body,
    @Header("Authorization") String token,
  );
}
