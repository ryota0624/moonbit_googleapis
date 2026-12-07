///|
/// Schema TypedValue
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TypedValue {
  bool_value : Bool?
  int64_value : String?
  double_value : Double?
  string_value : String?
  distribution_value : Json?
}

///|
/// Schema TimeInterval
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TimeInterval {
  end_time : String?
  start_time : String?
}

///|
/// Schema Aggregation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Aggregation {
  alignment_period : String?
  per_series_aligner : String?
  cross_series_reducer : String?
  group_by_fields : Array[String]?
}

///|
/// Schema MutationRecord
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MutationRecord {
  mutate_time : String?
  mutated_by : String?
}

///|
/// Schema AlertPolicy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AlertPolicy {
  name : String?
  display_name : String?
  documentation : Documentation?
  user_labels : Map[String, String]?
  conditions : Array[Condition]?
  combiner : String?
  enabled : Bool?
  validity : Json?
  notification_channels : Array[String]?
  creation_record : MutationRecord?
  mutation_record : MutationRecord?
  alert_strategy : AlertStrategy?
  severity : String?
}

///|
/// Schema Documentation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Documentation {
  content : String?
  mime_type : String?
  subject : String?
  links : Array[Link]?
}

///|
/// Schema Link
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Link {
  display_name : String?
  url : String?
}

///|
/// Schema Condition
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Condition {
  name : String?
  display_name : String?
  condition_threshold : MetricThreshold?
  condition_absent : MetricAbsence?
  condition_matched_log : LogMatch?
  condition_monitoring_query_language : MonitoringQueryLanguageCondition?
  condition_prometheus_query_language : PrometheusQueryLanguageCondition?
  condition_sql : SqlCondition?
}

///|
/// Schema Trigger
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Trigger {
  count : Int32?
  percent : Double?
}

///|
/// Schema MetricThreshold
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MetricThreshold {
  filter : String?
  aggregations : Array[Aggregation]?
  denominator_filter : String?
  denominator_aggregations : Array[Aggregation]?
  forecast_options : ForecastOptions?
  comparison : String?
  threshold_value : Double?
  duration : String?
  trigger : Trigger?
  evaluation_missing_data : String?
}

///|
/// Schema ForecastOptions
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ForecastOptions {
  forecast_horizon : String?
}

///|
/// Schema MetricAbsence
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MetricAbsence {
  filter : String?
  aggregations : Array[Aggregation]?
  duration : String?
  trigger : Trigger?
}

///|
/// Schema LogMatch
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LogMatch {
  filter : String?
  label_extractors : Map[String, String]?
}

///|
/// Schema MonitoringQueryLanguageCondition
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MonitoringQueryLanguageCondition {
  query : String?
  duration : String?
  trigger : Trigger?
  evaluation_missing_data : String?
}

///|
/// Schema PrometheusQueryLanguageCondition
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PrometheusQueryLanguageCondition {
  query : String?
  duration : String?
  evaluation_interval : String?
  labels : Map[String, String]?
  rule_group : String?
  alert_rule : String?
  disable_metric_validation : Bool?
}

///|
/// Schema SqlCondition
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SqlCondition {
  query : String?
  minutes : Minutes?
  hourly : Hourly?
  daily : Daily?
  row_count_test : RowCountTest?
  boolean_test : BooleanTest?
}

///|
/// Schema Minutes
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Minutes {
  periodicity : Int32?
}

///|
/// Schema Hourly
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Hourly {
  periodicity : Int32?
  minute_offset : Int32?
}

///|
/// Schema Daily
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Daily {
  periodicity : Int32?
  execution_time : Json?
}

///|
/// Schema RowCountTest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RowCountTest {
  comparison : String?
  threshold : String?
}

///|
/// Schema BooleanTest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BooleanTest {
  column : String?
}

///|
/// Schema AlertStrategy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AlertStrategy {
  notification_rate_limit : NotificationRateLimit?
  notification_prompts : Array[String]?
  auto_close : String?
  notification_channel_strategy : Array[NotificationChannelStrategy]?
}

///|
/// Schema NotificationRateLimit
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct NotificationRateLimit {
  period : String?
}

///|
/// Schema NotificationChannelStrategy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct NotificationChannelStrategy {
  notification_channel_names : Array[String]?
  renotify_interval : String?
}

///|
/// Schema CreateAlertPolicyRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateAlertPolicyRequest {
  name : String?
  alert_policy : AlertPolicy?
}

///|
/// Schema GetAlertPolicyRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetAlertPolicyRequest {
  name : String?
}

///|
/// Schema ListAlertPoliciesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListAlertPoliciesRequest {
  name : String?
  filter : String?
  order_by : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListAlertPoliciesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListAlertPoliciesResponse {
  alert_policies : Array[AlertPolicy]?
  next_page_token : String?
  total_size : Int32?
}

///|
/// Schema UpdateAlertPolicyRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateAlertPolicyRequest {
  update_mask : String?
  alert_policy : AlertPolicy?
}

///|
/// Schema DeleteAlertPolicyRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteAlertPolicyRequest {
  name : String?
}

///|
/// Schema DroppedLabels
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DroppedLabels {
  label : Map[String, String]?
}

///|
/// Schema Group
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Group {
  name : String?
  display_name : String?
  parent_name : String?
  filter : String?
  is_cluster : Bool?
}

///|
/// Schema ListGroupsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListGroupsRequest {
  name : String?
  children_of_group : String?
  ancestors_of_group : String?
  descendants_of_group : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListGroupsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListGroupsResponse {
  group : Array[Group]?
  next_page_token : String?
}

///|
/// Schema GetGroupRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetGroupRequest {
  name : String?
}

///|
/// Schema CreateGroupRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateGroupRequest {
  name : String?
  group : Group?
  validate_only : Bool?
}

///|
/// Schema UpdateGroupRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateGroupRequest {
  group : Group?
  validate_only : Bool?
}

///|
/// Schema DeleteGroupRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteGroupRequest {
  name : String?
  recursive : Bool?
}

///|
/// Schema ListGroupMembersRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListGroupMembersRequest {
  name : String?
  page_size : Int32?
  page_token : String?
  filter : String?
  interval : TimeInterval?
}

///|
/// Schema ListGroupMembersResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListGroupMembersResponse {
  members : Array[Json]?
  next_page_token : String?
  total_size : Int32?
}

///|
/// Schema Point
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Point {
  interval : TimeInterval?
  value : TypedValue?
}

///|
/// Schema TimeSeries
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TimeSeries {
  metric : Json?
  resource : Json?
  metadata : Json?
  metric_kind : String?
  value_type : String?
  points : Array[Point]?
  unit : String?
  description : String?
}

///|
/// Schema TimeSeriesDescriptor
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TimeSeriesDescriptor {
  label_descriptors : Array[Json]?
  point_descriptors : Array[ValueDescriptor]?
}

///|
/// Schema ValueDescriptor
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ValueDescriptor {
  key : String?
  value_type : String?
  metric_kind : String?
  unit : String?
}

///|
/// Schema TimeSeriesData
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TimeSeriesData {
  label_values : Array[LabelValue]?
  point_data : Array[PointData]?
}

///|
/// Schema PointData
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PointData {
  values : Array[TypedValue]?
  time_interval : TimeInterval?
}

///|
/// Schema LabelValue
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LabelValue {
  bool_value : Bool?
  int64_value : String?
  string_value : String?
}

///|
/// Schema QueryError
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct QueryError {
  locator : TextLocator?
  message : String?
}

///|
/// Schema TextLocator
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TextLocator {
  source : String?
  start_position : Position?
  end_position : Position?
  nested_locator : TextLocator?
  nesting_reason : String?
}

///|
/// Schema Position
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Position {
  line : Int32?
  column : Int32?
}

///|
/// Schema ListMonitoredResourceDescriptorsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListMonitoredResourceDescriptorsRequest {
  name : String?
  filter : String?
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
/// Schema GetMonitoredResourceDescriptorRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetMonitoredResourceDescriptorRequest {
  name : String?
}

///|
/// Schema ListMetricDescriptorsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListMetricDescriptorsRequest {
  name : String?
  filter : String?
  page_size : Int32?
  page_token : String?
  active_only : Bool?
}

///|
/// Schema ListMetricDescriptorsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListMetricDescriptorsResponse {
  metric_descriptors : Array[Json]?
  next_page_token : String?
}

///|
/// Schema GetMetricDescriptorRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetMetricDescriptorRequest {
  name : String?
}

///|
/// Schema CreateMetricDescriptorRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateMetricDescriptorRequest {
  name : String?
  metric_descriptor : Json?
}

///|
/// Schema DeleteMetricDescriptorRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteMetricDescriptorRequest {
  name : String?
}

///|
/// Schema ListTimeSeriesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTimeSeriesRequest {
  name : String?
  filter : String?
  interval : TimeInterval?
  aggregation : Aggregation?
  secondary_aggregation : Aggregation?
  order_by : String?
  view : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListTimeSeriesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTimeSeriesResponse {
  time_series : Array[TimeSeries]?
  next_page_token : String?
  execution_errors : Array[Json]?
  unit : String?
}

///|
/// Schema CreateTimeSeriesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateTimeSeriesRequest {
  name : String?
  time_series : Array[TimeSeries]?
}

///|
/// Schema CreateTimeSeriesError
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateTimeSeriesError {
  time_series : TimeSeries?
  status : Json?
}

///|
/// Schema CreateTimeSeriesSummary
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateTimeSeriesSummary {
  total_point_count : Int32?
  success_point_count : Int32?
  errors : Array[Error_]?
}

///|
/// Schema Error
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Error_ {
  status : Json?
  point_count : Int32?
}

///|
/// Schema QueryTimeSeriesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct QueryTimeSeriesRequest {
  name : String?
  query : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema QueryTimeSeriesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct QueryTimeSeriesResponse {
  time_series_descriptor : TimeSeriesDescriptor?
  time_series_data : Array[TimeSeriesData]?
  next_page_token : String?
  partial_errors : Array[Json]?
}

///|
/// Schema QueryErrorList
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct QueryErrorList {
  errors : Array[QueryError]?
  error_summary : String?
}

///|
/// Schema NotificationChannelDescriptor
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct NotificationChannelDescriptor {
  name : String?
  type_ : String?
  display_name : String?
  description : String?
  labels : Array[Json]?
  supported_tiers : Array[String]?
  launch_stage : String?
}

///|
/// Schema NotificationChannel
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct NotificationChannel {
  type_ : String?
  name : String?
  display_name : String?
  description : String?
  labels : Map[String, String]?
  user_labels : Map[String, String]?
  verification_status : String?
  enabled : Bool?
  creation_record : MutationRecord?
  mutation_records : Array[MutationRecord]?
}

///|
/// Schema ListNotificationChannelDescriptorsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListNotificationChannelDescriptorsRequest {
  name : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListNotificationChannelDescriptorsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListNotificationChannelDescriptorsResponse {
  channel_descriptors : Array[NotificationChannelDescriptor]?
  next_page_token : String?
}

///|
/// Schema GetNotificationChannelDescriptorRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetNotificationChannelDescriptorRequest {
  name : String?
}

///|
/// Schema CreateNotificationChannelRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateNotificationChannelRequest {
  name : String?
  notification_channel : NotificationChannel?
}

///|
/// Schema ListNotificationChannelsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListNotificationChannelsRequest {
  name : String?
  filter : String?
  order_by : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListNotificationChannelsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListNotificationChannelsResponse {
  notification_channels : Array[NotificationChannel]?
  next_page_token : String?
  total_size : Int32?
}

///|
/// Schema GetNotificationChannelRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetNotificationChannelRequest {
  name : String?
}

///|
/// Schema UpdateNotificationChannelRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateNotificationChannelRequest {
  update_mask : String?
  notification_channel : NotificationChannel?
}

///|
/// Schema DeleteNotificationChannelRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteNotificationChannelRequest {
  name : String?
  force : Bool?
}

///|
/// Schema SendNotificationChannelVerificationCodeRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SendNotificationChannelVerificationCodeRequest {
  name : String?
}

///|
/// Schema GetNotificationChannelVerificationCodeRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetNotificationChannelVerificationCodeRequest {
  name : String?
  expire_time : String?
}

///|
/// Schema GetNotificationChannelVerificationCodeResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetNotificationChannelVerificationCodeResponse {
  code : String?
  expire_time : String?
}

///|
/// Schema VerifyNotificationChannelRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct VerifyNotificationChannelRequest {
  name : String?
  code : String?
}

///|
/// Schema Service
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Service {
  name : String?
  display_name : String?
  custom : Custom?
  app_engine : AppEngine?
  cloud_endpoints : CloudEndpoints?
  cluster_istio : ClusterIstio?
  mesh_istio : MeshIstio?
  istio_canonical_service : IstioCanonicalService?
  cloud_run : CloudRun?
  gke_namespace : GkeNamespace?
  gke_workload : GkeWorkload?
  gke_service : GkeService?
  basic_service : BasicService?
  telemetry : Telemetry?
  user_labels : Map[String, String]?
}

///|
/// Schema Custom
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Custom {}

///|
/// Schema AppEngine
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AppEngine {
  module_id : String?
}

///|
/// Schema CloudEndpoints
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CloudEndpoints {
  service : String?
}

///|
/// Schema ClusterIstio
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ClusterIstio {
  location : String?
  cluster_name : String?
  service_namespace : String?
  service_name : String?
}

///|
/// Schema MeshIstio
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MeshIstio {
  mesh_uid : String?
  service_namespace : String?
  service_name : String?
}

///|
/// Schema IstioCanonicalService
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct IstioCanonicalService {
  mesh_uid : String?
  canonical_service_namespace : String?
  canonical_service : String?
}

///|
/// Schema CloudRun
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CloudRun {
  service_name : String?
  location : String?
}

///|
/// Schema GkeNamespace
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GkeNamespace {
  project_id : String?
  location : String?
  cluster_name : String?
  namespace_name : String?
}

///|
/// Schema GkeWorkload
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GkeWorkload {
  project_id : String?
  location : String?
  cluster_name : String?
  namespace_name : String?
  top_level_controller_type : String?
  top_level_controller_name : String?
}

///|
/// Schema GkeService
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GkeService {
  project_id : String?
  location : String?
  cluster_name : String?
  namespace_name : String?
  service_name : String?
}

///|
/// Schema BasicService
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BasicService {
  service_type : String?
  service_labels : Map[String, String]?
}

///|
/// Schema Telemetry
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Telemetry {
  resource_name : String?
}

///|
/// Schema ServiceLevelObjective
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ServiceLevelObjective {
  name : String?
  display_name : String?
  service_level_indicator : ServiceLevelIndicator?
  goal : Double?
  rolling_period : String?
  calendar_period : String?
  user_labels : Map[String, String]?
}

///|
/// Schema ServiceLevelIndicator
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ServiceLevelIndicator {
  basic_sli : BasicSli?
  request_based : RequestBasedSli?
  windows_based : WindowsBasedSli?
}

///|
/// Schema BasicSli
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(method_(rename="method"))), ToJson(rename_fields="camelCase", fields(method_(rename="method"))))
pub(all) struct BasicSli {
  method_ : Array[String]?
  location : Array[String]?
  version : Array[String]?
  availability : AvailabilityCriteria?
  latency : LatencyCriteria?
}

///|
/// Schema AvailabilityCriteria
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AvailabilityCriteria {}

///|
/// Schema LatencyCriteria
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct LatencyCriteria {
  threshold : String?
}

///|
/// Schema Range
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Range {
  min : Double?
  max : Double?
}

///|
/// Schema RequestBasedSli
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RequestBasedSli {
  good_total_ratio : TimeSeriesRatio?
  distribution_cut : DistributionCut?
}

///|
/// Schema TimeSeriesRatio
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TimeSeriesRatio {
  good_service_filter : String?
  bad_service_filter : String?
  total_service_filter : String?
}

///|
/// Schema DistributionCut
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DistributionCut {
  distribution_filter : String?
  range : Range?
}

///|
/// Schema WindowsBasedSli
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct WindowsBasedSli {
  good_bad_metric_filter : String?
  good_total_ratio_threshold : PerformanceThreshold?
  metric_mean_in_range : MetricRange?
  metric_sum_in_range : MetricRange?
  window_period : String?
}

///|
/// Schema PerformanceThreshold
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PerformanceThreshold {
  performance : RequestBasedSli?
  basic_sli_performance : BasicSli?
  threshold : Double?
}

///|
/// Schema MetricRange
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MetricRange {
  time_series : String?
  range : Range?
}

///|
/// Schema CreateServiceRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateServiceRequest {
  parent : String?
  service_id : String?
  service : Service?
}

///|
/// Schema GetServiceRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetServiceRequest {
  name : String?
}

///|
/// Schema ListServicesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListServicesRequest {
  parent : String?
  filter : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListServicesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListServicesResponse {
  services : Array[Service]?
  next_page_token : String?
}

///|
/// Schema UpdateServiceRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateServiceRequest {
  service : Service?
  update_mask : String?
}

///|
/// Schema DeleteServiceRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteServiceRequest {
  name : String?
}

///|
/// Schema CreateServiceLevelObjectiveRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateServiceLevelObjectiveRequest {
  parent : String?
  service_level_objective_id : String?
  service_level_objective : ServiceLevelObjective?
}

///|
/// Schema GetServiceLevelObjectiveRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetServiceLevelObjectiveRequest {
  name : String?
  view : String?
}

///|
/// Schema ListServiceLevelObjectivesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListServiceLevelObjectivesRequest {
  parent : String?
  filter : String?
  page_size : Int32?
  page_token : String?
  view : String?
}

///|
/// Schema ListServiceLevelObjectivesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListServiceLevelObjectivesResponse {
  service_level_objectives : Array[ServiceLevelObjective]?
  next_page_token : String?
}

///|
/// Schema UpdateServiceLevelObjectiveRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateServiceLevelObjectiveRequest {
  service_level_objective : ServiceLevelObjective?
  update_mask : String?
}

///|
/// Schema DeleteServiceLevelObjectiveRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteServiceLevelObjectiveRequest {
  name : String?
}

///|
/// Schema Snooze
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Snooze {
  name : String?
  criteria : Criteria?
  interval : TimeInterval?
  display_name : String?
}

///|
/// Schema Criteria
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Criteria {
  policies : Array[String]?
  filter : String?
}

///|
/// Schema CreateSnoozeRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateSnoozeRequest {
  parent : String?
  snooze : Snooze?
}

///|
/// Schema ListSnoozesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSnoozesRequest {
  parent : String?
  filter : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListSnoozesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSnoozesResponse {
  snoozes : Array[Snooze]?
  next_page_token : String?
}

///|
/// Schema GetSnoozeRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetSnoozeRequest {
  name : String?
}

///|
/// Schema UpdateSnoozeRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateSnoozeRequest {
  snooze : Snooze?
  update_mask : String?
}

///|
/// Schema SpanContext
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SpanContext {
  span_name : String?
}

///|
/// Schema InternalChecker
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct InternalChecker {
  name : String?
  display_name : String?
  network : String?
  gcp_zone : String?
  peer_project_id : String?
  state : String?
}

///|
/// Schema SyntheticMonitorTarget
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SyntheticMonitorTarget {
  cloud_function_v2 : CloudFunctionV2Target?
}

///|
/// Schema CloudFunctionV2Target
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CloudFunctionV2Target {
  name : String?
  cloud_run_revision : Json?
}

///|
/// Schema UptimeCheckConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UptimeCheckConfig {
  name : String?
  display_name : String?
  monitored_resource : Json?
  resource_group : ResourceGroup?
  synthetic_monitor : SyntheticMonitorTarget?
  http_check : HttpCheck?
  tcp_check : TcpCheck?
  period : String?
  timeout : String?
  content_matchers : Array[ContentMatcher]?
  checker_type : String?
  selected_regions : Array[String]?
  is_internal : Bool?
  internal_checkers : Array[InternalChecker]?
  user_labels : Map[String, String]?
}

///|
/// Schema ResourceGroup
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ResourceGroup {
  group_id : String?
  resource_type : String?
}

///|
/// Schema PingConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PingConfig {
  pings_count : Int32?
}

///|
/// Schema HttpCheck
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct HttpCheck {
  request_method : String?
  use_ssl : Bool?
  path : String?
  port : Int32?
  auth_info : BasicAuthentication?
  mask_headers : Bool?
  headers : Map[String, String]?
  content_type : String?
  custom_content_type : String?
  validate_ssl : Bool?
  body : String?
  accepted_response_status_codes : Array[ResponseStatusCode]?
  ping_config : PingConfig?
  service_agent_authentication : ServiceAgentAuthentication?
}

///|
/// Schema BasicAuthentication
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BasicAuthentication {
  username : String?
  password : String?
}

///|
/// Schema ResponseStatusCode
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ResponseStatusCode {
  status_value : Int32?
  status_class : String?
}

///|
/// Schema ServiceAgentAuthentication
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct ServiceAgentAuthentication {
  type_ : String?
}

///|
/// Schema TcpCheck
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TcpCheck {
  port : Int32?
  ping_config : PingConfig?
}

///|
/// Schema ContentMatcher
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ContentMatcher {
  content : String?
  matcher : String?
  json_path_matcher : JsonPathMatcher?
}

///|
/// Schema JsonPathMatcher
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct JsonPathMatcher {
  json_path : String?
  json_matcher : String?
}

///|
/// Schema UptimeCheckIp
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UptimeCheckIp {
  region : String?
  location : String?
  ip_address : String?
}

///|
/// Schema ListUptimeCheckConfigsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListUptimeCheckConfigsRequest {
  parent : String?
  filter : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListUptimeCheckConfigsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListUptimeCheckConfigsResponse {
  uptime_check_configs : Array[UptimeCheckConfig]?
  next_page_token : String?
  total_size : Int32?
}

///|
/// Schema GetUptimeCheckConfigRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetUptimeCheckConfigRequest {
  name : String?
}

///|
/// Schema CreateUptimeCheckConfigRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateUptimeCheckConfigRequest {
  parent : String?
  uptime_check_config : UptimeCheckConfig?
}

///|
/// Schema UpdateUptimeCheckConfigRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateUptimeCheckConfigRequest {
  update_mask : String?
  uptime_check_config : UptimeCheckConfig?
}

///|
/// Schema DeleteUptimeCheckConfigRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteUptimeCheckConfigRequest {
  name : String?
}

///|
/// Schema ListUptimeCheckIpsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListUptimeCheckIpsRequest {
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListUptimeCheckIpsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListUptimeCheckIpsResponse {
  uptime_check_ips : Array[UptimeCheckIp]?
  next_page_token : String?
}
