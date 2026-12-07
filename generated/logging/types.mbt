///|
/// Schema LogEntry
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogEntry {
  log_name : String?
  resource : Json?
  proto_payload : Json?
  text_payload : String?
  json_payload : Json?
  timestamp : String?
  receive_timestamp : String?
  severity : String?
  insert_id : String?
  http_request : Json?
  labels : Map[String, String]?
  operation : LogEntryOperation?
  trace : String?
  span_id : String?
  trace_sampled : Bool?
  source_location : LogEntrySourceLocation?
  split : LogSplit?
}

///|
/// Schema LogEntryOperation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogEntryOperation {
  id : String?
  producer : String?
  first : Bool?
  last : Bool?
}

///|
/// Schema LogEntrySourceLocation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogEntrySourceLocation {
  file : String?
  line : String?
  function : String?
}

///|
/// Schema LogSplit
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogSplit {
  uid : String?
  index : Int32?
  total_splits : Int32?
}

///|
/// Schema DeleteLogRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteLogRequest {
  log_name : String?
}

///|
/// Schema WriteLogEntriesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct WriteLogEntriesRequest {
  log_name : String?
  resource : Json?
  labels : Map[String, String]?
  entries : Array[LogEntry]?
  partial_success : Bool?
  dry_run : Bool?
}

///|
/// Schema WriteLogEntriesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct WriteLogEntriesResponse {}

///|
/// Schema WriteLogEntriesPartialErrors
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct WriteLogEntriesPartialErrors {
  log_entry_errors : Array[LogEntryErrorsEntry]?
}

///|
/// Schema LogEntryErrorsEntry
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogEntryErrorsEntry {
  key : Int32?
  value : Json?
}

///|
/// Schema ListLogEntriesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListLogEntriesRequest {
  resource_names : Array[String]?
  filter : String?
  order_by : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListLogEntriesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListLogEntriesResponse {
  entries : Array[LogEntry]?
  next_page_token : String?
}

///|
/// Schema ListMonitoredResourceDescriptorsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListMonitoredResourceDescriptorsRequest {
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListMonitoredResourceDescriptorsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListMonitoredResourceDescriptorsResponse {
  resource_descriptors : Array[Json]?
  next_page_token : String?
}

///|
/// Schema ListLogsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListLogsRequest {
  parent : String?
  resource_names : Array[String]?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListLogsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListLogsResponse {
  log_names : Array[String]?
  next_page_token : String?
}

///|
/// Schema TailLogEntriesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TailLogEntriesRequest {
  resource_names : Array[String]?
  filter : String?
  buffer_window : String?
}

///|
/// Schema TailLogEntriesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TailLogEntriesResponse {
  entries : Array[LogEntry]?
  suppression_info : Array[SuppressionInfo]?
}

///|
/// Schema SuppressionInfo
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SuppressionInfo {
  reason : String?
  suppressed_count : Int32?
}

///|
/// Schema IndexConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct IndexConfig {
  field_path : String?
  type_ : String?
  create_time : String?
}

///|
/// Schema LogBucket
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogBucket {
  name : String?
  description : String?
  create_time : String?
  update_time : String?
  retention_days : Int32?
  locked : Bool?
  lifecycle_state : String?
  analytics_enabled : Bool?
  restricted_fields : Array[String]?
  index_configs : Array[IndexConfig]?
  cmek_settings : CmekSettings?
}

///|
/// Schema LogView
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogView {
  name : String?
  description : String?
  create_time : String?
  update_time : String?
  filter : String?
}

///|
/// Schema LogSink
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogSink {
  name : String?
  destination : String?
  filter : String?
  description : String?
  disabled : Bool?
  exclusions : Array[LogExclusion]?
  output_version_format : String?
  writer_identity : String?
  include_children : Bool?
  bigquery_options : BigQueryOptions?
  create_time : String?
  update_time : String?
}

///|
/// Schema BigQueryDataset
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BigQueryDataset {
  dataset_id : String?
}

///|
/// Schema Link
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Link {
  name : String?
  description : String?
  create_time : String?
  lifecycle_state : String?
  bigquery_dataset : BigQueryDataset?
}

///|
/// Schema BigQueryOptions
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BigQueryOptions {
  use_partitioned_tables : Bool?
  uses_timestamp_column_partitioning : Bool?
}

///|
/// Schema ListBucketsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListBucketsRequest {
  parent : String?
  page_token : String?
  page_size : Int32?
}

///|
/// Schema ListBucketsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListBucketsResponse {
  buckets : Array[LogBucket]?
  next_page_token : String?
}

///|
/// Schema CreateBucketRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateBucketRequest {
  parent : String?
  bucket_id : String?
  bucket : LogBucket?
}

///|
/// Schema UpdateBucketRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateBucketRequest {
  name : String?
  bucket : LogBucket?
  update_mask : String?
}

///|
/// Schema GetBucketRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetBucketRequest {
  name : String?
}

///|
/// Schema DeleteBucketRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteBucketRequest {
  name : String?
}

///|
/// Schema UndeleteBucketRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UndeleteBucketRequest {
  name : String?
}

///|
/// Schema ListViewsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListViewsRequest {
  parent : String?
  page_token : String?
  page_size : Int32?
}

///|
/// Schema ListViewsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListViewsResponse {
  views : Array[LogView]?
  next_page_token : String?
}

///|
/// Schema CreateViewRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateViewRequest {
  parent : String?
  view_id : String?
  view : LogView?
}

///|
/// Schema UpdateViewRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateViewRequest {
  name : String?
  view : LogView?
  update_mask : String?
}

///|
/// Schema GetViewRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetViewRequest {
  name : String?
}

///|
/// Schema DeleteViewRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteViewRequest {
  name : String?
}

///|
/// Schema ListSinksRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSinksRequest {
  parent : String?
  page_token : String?
  page_size : Int32?
}

///|
/// Schema ListSinksResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSinksResponse {
  sinks : Array[LogSink]?
  next_page_token : String?
}

///|
/// Schema GetSinkRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetSinkRequest {
  sink_name : String?
}

///|
/// Schema CreateSinkRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateSinkRequest {
  parent : String?
  sink : LogSink?
  unique_writer_identity : Bool?
}

///|
/// Schema UpdateSinkRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateSinkRequest {
  sink_name : String?
  sink : LogSink?
  unique_writer_identity : Bool?
  update_mask : String?
}

///|
/// Schema DeleteSinkRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteSinkRequest {
  sink_name : String?
}

///|
/// Schema CreateLinkRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateLinkRequest {
  parent : String?
  link : Link?
  link_id : String?
}

///|
/// Schema DeleteLinkRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteLinkRequest {
  name : String?
}

///|
/// Schema ListLinksRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListLinksRequest {
  parent : String?
  page_token : String?
  page_size : Int32?
}

///|
/// Schema ListLinksResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListLinksResponse {
  links : Array[Link]?
  next_page_token : String?
}

///|
/// Schema GetLinkRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetLinkRequest {
  name : String?
}

///|
/// Schema LogExclusion
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogExclusion {
  name : String?
  description : String?
  filter : String?
  disabled : Bool?
  create_time : String?
  update_time : String?
}

///|
/// Schema ListExclusionsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListExclusionsRequest {
  parent : String?
  page_token : String?
  page_size : Int32?
}

///|
/// Schema ListExclusionsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListExclusionsResponse {
  exclusions : Array[LogExclusion]?
  next_page_token : String?
}

///|
/// Schema GetExclusionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetExclusionRequest {
  name : String?
}

///|
/// Schema CreateExclusionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateExclusionRequest {
  parent : String?
  exclusion : LogExclusion?
}

///|
/// Schema UpdateExclusionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateExclusionRequest {
  name : String?
  exclusion : LogExclusion?
  update_mask : String?
}

///|
/// Schema DeleteExclusionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteExclusionRequest {
  name : String?
}

///|
/// Schema GetCmekSettingsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetCmekSettingsRequest {
  name : String?
}

///|
/// Schema UpdateCmekSettingsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateCmekSettingsRequest {
  name : String?
  cmek_settings : CmekSettings?
  update_mask : String?
}

///|
/// Schema CmekSettings
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CmekSettings {
  name : String?
  kms_key_name : String?
  kms_key_version_name : String?
  service_account_id : String?
}

///|
/// Schema GetSettingsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetSettingsRequest {
  name : String?
}

///|
/// Schema UpdateSettingsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateSettingsRequest {
  name : String?
  settings : Settings?
  update_mask : String?
}

///|
/// Schema Settings
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Settings {
  name : String?
  kms_key_name : String?
  kms_service_account_id : String?
  storage_location : String?
  disable_default_sink : Bool?
}

///|
/// Schema CopyLogEntriesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CopyLogEntriesRequest {
  name : String?
  filter : String?
  destination : String?
}

///|
/// Schema CopyLogEntriesMetadata
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CopyLogEntriesMetadata {
  start_time : String?
  end_time : String?
  state : String?
  cancellation_requested : Bool?
  request : CopyLogEntriesRequest?
  progress : Int32?
  writer_identity : String?
}

///|
/// Schema CopyLogEntriesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CopyLogEntriesResponse {
  log_entries_copied_count : String?
}

///|
/// Schema BucketMetadata
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BucketMetadata {
  start_time : String?
  end_time : String?
  state : String?
  create_bucket_request : CreateBucketRequest?
  update_bucket_request : UpdateBucketRequest?
}

///|
/// Schema LinkMetadata
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LinkMetadata {
  start_time : String?
  end_time : String?
  state : String?
  create_link_request : CreateLinkRequest?
  delete_link_request : DeleteLinkRequest?
}

///|
/// Schema LocationMetadata
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LocationMetadata {
  log_analytics_enabled : Bool?
}

///|
/// Schema LogMetric
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogMetric {
  name : String?
  description : String?
  filter : String?
  bucket_name : String?
  disabled : Bool?
  metric_descriptor : Json?
  value_extractor : String?
  label_extractors : Map[String, String]?
  bucket_options : Json?
  create_time : String?
  update_time : String?
  version : String?
}

///|
/// Schema ListLogMetricsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListLogMetricsRequest {
  parent : String?
  page_token : String?
  page_size : Int32?
}

///|
/// Schema ListLogMetricsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListLogMetricsResponse {
  metrics : Array[LogMetric]?
  next_page_token : String?
}

///|
/// Schema GetLogMetricRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetLogMetricRequest {
  metric_name : String?
}

///|
/// Schema CreateLogMetricRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateLogMetricRequest {
  parent : String?
  metric : LogMetric?
}

///|
/// Schema UpdateLogMetricRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateLogMetricRequest {
  metric_name : String?
  metric : LogMetric?
}

///|
/// Schema DeleteLogMetricRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteLogMetricRequest {
  metric_name : String?
}
