///|
/// Schema ErrorGroup
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ErrorGroup {
  name : String?
  group_id : String?
  tracking_issues : Array[TrackingIssue]?
  resolution_status : String?
}

///|
/// Schema TrackingIssue
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TrackingIssue {
  url : String?
}

///|
/// Schema ErrorEvent
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ErrorEvent {
  event_time : String?
  service_context : ServiceContext?
  message : String?
  context : ErrorContext?
}

///|
/// Schema ServiceContext
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ServiceContext {
  service : String?
  version : String?
  resource_type : String?
}

///|
/// Schema ErrorContext
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ErrorContext {
  http_request : HttpRequestContext?
  user : String?
  report_location : SourceLocation?
}

///|
/// Schema HttpRequestContext
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(method_(rename="method"))), ToJson(rename_fields="camelCase", fields(method_(rename="method"))))
pub(all) struct HttpRequestContext {
  method_ : String?
  url : String?
  user_agent : String?
  referrer : String?
  response_status_code : Int32?
  remote_ip : String?
}

///|
/// Schema SourceLocation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SourceLocation {
  file_path : String?
  line_number : Int32?
  function_name : String?
}

///|
/// Schema GetGroupRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetGroupRequest {
  group_name : String?
}

///|
/// Schema UpdateGroupRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateGroupRequest {
  group : ErrorGroup?
}

///|
/// Schema ListGroupStatsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListGroupStatsRequest {
  project_name : String?
  group_id : Array[String]?
  service_filter : ServiceContextFilter?
  time_range : QueryTimeRange?
  timed_count_duration : String?
  alignment : String?
  alignment_time : String?
  order : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListGroupStatsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListGroupStatsResponse {
  error_group_stats : Array[ErrorGroupStats]?
  next_page_token : String?
  time_range_begin : String?
}

///|
/// Schema ErrorGroupStats
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ErrorGroupStats {
  group : ErrorGroup?
  count : String?
  affected_users_count : String?
  timed_counts : Array[TimedCount]?
  first_seen_time : String?
  last_seen_time : String?
  affected_services : Array[ServiceContext]?
  num_affected_services : Int32?
  representative : ErrorEvent?
}

///|
/// Schema TimedCount
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TimedCount {
  count : String?
  start_time : String?
  end_time : String?
}

///|
/// Schema ListEventsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListEventsRequest {
  project_name : String?
  group_id : String?
  service_filter : ServiceContextFilter?
  time_range : QueryTimeRange?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListEventsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListEventsResponse {
  error_events : Array[ErrorEvent]?
  next_page_token : String?
  time_range_begin : String?
}

///|
/// Schema QueryTimeRange
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct QueryTimeRange {
  period : String?
}

///|
/// Schema ServiceContextFilter
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ServiceContextFilter {
  service : String?
  version : String?
  resource_type : String?
}

///|
/// Schema DeleteEventsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteEventsRequest {
  project_name : String?
}

///|
/// Schema DeleteEventsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteEventsResponse {}

///|
/// Schema ReportErrorEventRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReportErrorEventRequest {
  project_name : String?
  event : ReportedErrorEvent?
}

///|
/// Schema ReportErrorEventResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReportErrorEventResponse {}

///|
/// Schema ReportedErrorEvent
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReportedErrorEvent {
  event_time : String?
  service_context : ServiceContext?
  message : String?
  context : ErrorContext?
}
