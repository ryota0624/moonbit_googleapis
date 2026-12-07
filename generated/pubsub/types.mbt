///|
/// Schema Schema
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct Schema {
  name : String?
  type_ : String?
  definition : String?
  revision_id : String?
  revision_create_time : String?
}

///|
/// Schema CreateSchemaRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateSchemaRequest {
  parent : String?
  schema : Schema?
  schema_id : String?
}

///|
/// Schema GetSchemaRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetSchemaRequest {
  name : String?
  view : String?
}

///|
/// Schema ListSchemasRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSchemasRequest {
  parent : String?
  view : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListSchemasResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSchemasResponse {
  schemas : Array[Schema]?
  next_page_token : String?
}

///|
/// Schema ListSchemaRevisionsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSchemaRevisionsRequest {
  name : String?
  view : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListSchemaRevisionsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSchemaRevisionsResponse {
  schemas : Array[Schema]?
  next_page_token : String?
}

///|
/// Schema CommitSchemaRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CommitSchemaRequest {
  name : String?
  schema : Schema?
}

///|
/// Schema RollbackSchemaRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RollbackSchemaRequest {
  name : String?
  revision_id : String?
}

///|
/// Schema DeleteSchemaRevisionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteSchemaRevisionRequest {
  name : String?
  revision_id : String?
}

///|
/// Schema DeleteSchemaRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteSchemaRequest {
  name : String?
}

///|
/// Schema ValidateSchemaRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ValidateSchemaRequest {
  parent : String?
  schema : Schema?
}

///|
/// Schema ValidateSchemaResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ValidateSchemaResponse {}

///|
/// Schema ValidateMessageRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ValidateMessageRequest {
  parent : String?
  name : String?
  schema : Schema?
  message : String?
  encoding : String?
}

///|
/// Schema ValidateMessageResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ValidateMessageResponse {}

///|
/// Schema MessageStoragePolicy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MessageStoragePolicy {
  allowed_persistence_regions : Array[String]?
  enforce_in_transit : Bool?
}

///|
/// Schema SchemaSettings
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SchemaSettings {
  schema : String?
  encoding : String?
  first_revision_id : String?
  last_revision_id : String?
}

///|
/// Schema IngestionDataSourceSettings
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct IngestionDataSourceSettings {
  aws_kinesis : AwsKinesis?
  cloud_storage : CloudStorage?
  azure_event_hubs : AzureEventHubs?
  aws_msk : AwsMsk?
  confluent_cloud : ConfluentCloud?
  platform_logs_settings : PlatformLogsSettings?
}

///|
/// Schema AwsKinesis
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AwsKinesis {
  state : String?
  stream_arn : String?
  consumer_arn : String?
  aws_role_arn : String?
  gcp_service_account : String?
}

///|
/// Schema CloudStorage
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CloudStorage {
  state : String?
  bucket : String?
  text_format : TextFormat?
  avro_format : AvroFormat?
  pubsub_avro_format : PubSubAvroFormat?
  minimum_object_create_time : String?
  match_glob : String?
}

///|
/// Schema TextFormat
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TextFormat {
  delimiter : String?
}

///|
/// Schema AvroFormat
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AvroFormat {}

///|
/// Schema PubSubAvroFormat
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PubSubAvroFormat {}

///|
/// Schema AzureEventHubs
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(namespace_(rename="namespace"))), ToJson(rename_fields="camelCase", fields(namespace_(rename="namespace"))))
pub(all) struct AzureEventHubs {
  state : String?
  resource_group : String?
  namespace_ : String?
  event_hub : String?
  client_id : String?
  tenant_id : String?
  subscription_id : String?
  gcp_service_account : String?
}

///|
/// Schema AwsMsk
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AwsMsk {
  state : String?
  cluster_arn : String?
  topic : String?
  aws_role_arn : String?
  gcp_service_account : String?
}

///|
/// Schema ConfluentCloud
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ConfluentCloud {
  state : String?
  bootstrap_server : String?
  cluster_id : String?
  topic : String?
  identity_pool_id : String?
  gcp_service_account : String?
}

///|
/// Schema PlatformLogsSettings
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PlatformLogsSettings {
  severity : String?
}

///|
/// Schema IngestionFailureEvent
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct IngestionFailureEvent {
  topic : String?
  error_message : String?
  cloud_storage_failure : CloudStorageFailure?
  aws_msk_failure : AwsMskFailureReason?
  azure_event_hubs_failure : AzureEventHubsFailureReason?
  confluent_cloud_failure : ConfluentCloudFailureReason?
  aws_kinesis_failure : AwsKinesisFailureReason?
}

///|
/// Schema ApiViolationReason
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ApiViolationReason {}

///|
/// Schema AvroFailureReason
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AvroFailureReason {}

///|
/// Schema SchemaViolationReason
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SchemaViolationReason {}

///|
/// Schema MessageTransformationFailureReason
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MessageTransformationFailureReason {}

///|
/// Schema CloudStorageFailure
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CloudStorageFailure {
  bucket : String?
  object_name : String?
  object_generation : String?
  avro_failure_reason : AvroFailureReason?
  api_violation_reason : ApiViolationReason?
  schema_violation_reason : SchemaViolationReason?
  message_transformation_failure_reason : MessageTransformationFailureReason?
}

///|
/// Schema AwsMskFailureReason
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AwsMskFailureReason {
  cluster_arn : String?
  kafka_topic : String?
  partition_id : String?
  offset : String?
  api_violation_reason : ApiViolationReason?
  schema_violation_reason : SchemaViolationReason?
  message_transformation_failure_reason : MessageTransformationFailureReason?
}

///|
/// Schema AzureEventHubsFailureReason
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(namespace_(rename="namespace"))), ToJson(rename_fields="camelCase", fields(namespace_(rename="namespace"))))
pub(all) struct AzureEventHubsFailureReason {
  namespace_ : String?
  event_hub : String?
  partition_id : String?
  offset : String?
  api_violation_reason : ApiViolationReason?
  schema_violation_reason : SchemaViolationReason?
  message_transformation_failure_reason : MessageTransformationFailureReason?
}

///|
/// Schema ConfluentCloudFailureReason
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ConfluentCloudFailureReason {
  cluster_id : String?
  kafka_topic : String?
  partition_id : String?
  offset : String?
  api_violation_reason : ApiViolationReason?
  schema_violation_reason : SchemaViolationReason?
  message_transformation_failure_reason : MessageTransformationFailureReason?
}

///|
/// Schema AwsKinesisFailureReason
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AwsKinesisFailureReason {
  stream_arn : String?
  partition_key : String?
  sequence_number : String?
  schema_violation_reason : SchemaViolationReason?
  message_transformation_failure_reason : MessageTransformationFailureReason?
  api_violation_reason : ApiViolationReason?
}

///|
/// Schema JavaScriptUDF
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct JavaScriptUDF {
  function_name : String?
  code : String?
}

///|
/// Schema AIInference
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AIInference {
  endpoint : String?
  unstructured_inference : UnstructuredInference?
  service_account_email : String?
}

///|
/// Schema UnstructuredInference
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UnstructuredInference {
  parameters : Json?
}

///|
/// Schema MessageTransform
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MessageTransform {
  javascript_udf : JavaScriptUDF?
  ai_inference : AIInference?
  enabled : Bool?
  disabled : Bool?
}

///|
/// Schema Topic
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Topic {
  name : String?
  labels : Map[String, String]?
  message_storage_policy : MessageStoragePolicy?
  kms_key_name : String?
  schema_settings : SchemaSettings?
  satisfies_pzs : Bool?
  message_retention_duration : String?
  state : String?
  ingestion_data_source_settings : IngestionDataSourceSettings?
  message_transforms : Array[MessageTransform]?
  tags : Map[String, String]?
}

///|
/// Schema PubsubMessage
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PubsubMessage {
  data : String?
  attributes : Map[String, String]?
  message_id : String?
  publish_time : String?
  ordering_key : String?
}

///|
/// Schema GetTopicRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetTopicRequest {
  topic : String?
}

///|
/// Schema UpdateTopicRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateTopicRequest {
  topic : Topic?
  update_mask : String?
}

///|
/// Schema PublishRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PublishRequest {
  topic : String?
  messages : Array[PubsubMessage]?
}

///|
/// Schema PublishResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PublishResponse {
  message_ids : Array[String]?
}

///|
/// Schema ListTopicsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTopicsRequest {
  project : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListTopicsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTopicsResponse {
  topics : Array[Topic]?
  next_page_token : String?
}

///|
/// Schema ListTopicSubscriptionsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTopicSubscriptionsRequest {
  topic : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListTopicSubscriptionsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTopicSubscriptionsResponse {
  subscriptions : Array[String]?
  next_page_token : String?
}

///|
/// Schema ListTopicSnapshotsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTopicSnapshotsRequest {
  topic : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListTopicSnapshotsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTopicSnapshotsResponse {
  snapshots : Array[String]?
  next_page_token : String?
}

///|
/// Schema DeleteTopicRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteTopicRequest {
  topic : String?
}

///|
/// Schema DetachSubscriptionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DetachSubscriptionRequest {
  subscription : String?
}

///|
/// Schema DetachSubscriptionResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DetachSubscriptionResponse {}

///|
/// Schema Subscription
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Subscription {
  name : String?
  topic : String?
  push_config : PushConfig?
  bigquery_config : BigQueryConfig?
  cloud_storage_config : CloudStorageConfig?
  bigtable_config : BigtableConfig?
  ack_deadline_seconds : Int32?
  retain_acked_messages : Bool?
  message_retention_duration : String?
  labels : Map[String, String]?
  enable_message_ordering : Bool?
  expiration_policy : ExpirationPolicy?
  filter : String?
  dead_letter_policy : DeadLetterPolicy?
  retry_policy : RetryPolicy?
  detached : Bool?
  enable_exactly_once_delivery : Bool?
  topic_message_retention_duration : String?
  state : String?
  analytics_hub_subscription_info : AnalyticsHubSubscriptionInfo?
  message_transforms : Array[MessageTransform]?
  tags : Map[String, String]?
}

///|
/// Schema AnalyticsHubSubscriptionInfo
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AnalyticsHubSubscriptionInfo {
  listing : String?
  subscription : String?
}

///|
/// Schema RetryPolicy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RetryPolicy {
  minimum_backoff : String?
  maximum_backoff : String?
}

///|
/// Schema DeadLetterPolicy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeadLetterPolicy {
  dead_letter_topic : String?
  max_delivery_attempts : Int32?
}

///|
/// Schema ExpirationPolicy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ExpirationPolicy {
  ttl : String?
}

///|
/// Schema PushConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PushConfig {
  push_endpoint : String?
  attributes : Map[String, String]?
  oidc_token : OidcToken?
  pubsub_wrapper : PubsubWrapper?
  no_wrapper : NoWrapper?
}

///|
/// Schema OidcToken
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct OidcToken {
  service_account_email : String?
  audience : String?
}

///|
/// Schema PubsubWrapper
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PubsubWrapper {}

///|
/// Schema NoWrapper
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct NoWrapper {
  write_metadata : Bool?
}

///|
/// Schema BigQueryConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BigQueryConfig {
  table : String?
  use_topic_schema : Bool?
  write_metadata : Bool?
  drop_unknown_fields : Bool?
  state : String?
  use_table_schema : Bool?
  service_account_email : String?
}

///|
/// Schema BigtableConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BigtableConfig {
  table : String?
  app_profile_id : String?
  service_account_email : String?
  write_metadata : Bool?
  state : String?
}

///|
/// Schema CloudStorageConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CloudStorageConfig {
  bucket : String?
  filename_prefix : String?
  filename_suffix : String?
  filename_datetime_format : String?
  text_config : TextConfig?
  avro_config : AvroConfig?
  max_duration : String?
  max_bytes : String?
  max_messages : String?
  state : String?
  service_account_email : String?
}

///|
/// Schema TextConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TextConfig {}

///|
/// Schema AvroConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AvroConfig {
  write_metadata : Bool?
  use_topic_schema : Bool?
}

///|
/// Schema ReceivedMessage
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReceivedMessage {
  ack_id : String?
  message : PubsubMessage?
  delivery_attempt : Int32?
}

///|
/// Schema GetSubscriptionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetSubscriptionRequest {
  subscription : String?
}

///|
/// Schema UpdateSubscriptionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateSubscriptionRequest {
  subscription : Subscription?
  update_mask : String?
}

///|
/// Schema ListSubscriptionsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSubscriptionsRequest {
  project : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListSubscriptionsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSubscriptionsResponse {
  subscriptions : Array[Subscription]?
  next_page_token : String?
}

///|
/// Schema DeleteSubscriptionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteSubscriptionRequest {
  subscription : String?
}

///|
/// Schema ModifyPushConfigRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ModifyPushConfigRequest {
  subscription : String?
  push_config : PushConfig?
}

///|
/// Schema PullRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PullRequest {
  subscription : String?
  return_immediately : Bool?
  max_messages : Int32?
}

///|
/// Schema PullResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PullResponse {
  received_messages : Array[ReceivedMessage]?
}

///|
/// Schema ModifyAckDeadlineRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ModifyAckDeadlineRequest {
  subscription : String?
  ack_ids : Array[String]?
  ack_deadline_seconds : Int32?
}

///|
/// Schema AcknowledgeRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AcknowledgeRequest {
  subscription : String?
  ack_ids : Array[String]?
}

///|
/// Schema StreamingPullRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StreamingPullRequest {
  subscription : String?
  ack_ids : Array[String]?
  modify_deadline_seconds : Array[Int32]?
  modify_deadline_ack_ids : Array[String]?
  stream_ack_deadline_seconds : Int32?
  client_id : String?
  max_outstanding_messages : String?
  max_outstanding_bytes : String?
  protocol_version : String?
}

///|
/// Schema StreamingPullResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StreamingPullResponse {
  received_messages : Array[ReceivedMessage]?
  acknowledge_confirmation : AcknowledgeConfirmation?
  modify_ack_deadline_confirmation : ModifyAckDeadlineConfirmation?
  subscription_properties : SubscriptionProperties?
}

///|
/// Schema AcknowledgeConfirmation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AcknowledgeConfirmation {
  ack_ids : Array[String]?
  invalid_ack_ids : Array[String]?
  unordered_ack_ids : Array[String]?
  temporary_failed_ack_ids : Array[String]?
}

///|
/// Schema ModifyAckDeadlineConfirmation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ModifyAckDeadlineConfirmation {
  ack_ids : Array[String]?
  invalid_ack_ids : Array[String]?
  temporary_failed_ack_ids : Array[String]?
}

///|
/// Schema SubscriptionProperties
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SubscriptionProperties {
  exactly_once_delivery_enabled : Bool?
  message_ordering_enabled : Bool?
}

///|
/// Schema CreateSnapshotRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateSnapshotRequest {
  name : String?
  subscription : String?
  labels : Map[String, String]?
  tags : Map[String, String]?
}

///|
/// Schema UpdateSnapshotRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateSnapshotRequest {
  snapshot : Snapshot?
  update_mask : String?
}

///|
/// Schema Snapshot
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Snapshot {
  name : String?
  topic : String?
  expire_time : String?
  labels : Map[String, String]?
}

///|
/// Schema GetSnapshotRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetSnapshotRequest {
  snapshot : String?
}

///|
/// Schema ListSnapshotsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSnapshotsRequest {
  project : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListSnapshotsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListSnapshotsResponse {
  snapshots : Array[Snapshot]?
  next_page_token : String?
}

///|
/// Schema DeleteSnapshotRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteSnapshotRequest {
  snapshot : String?
}

///|
/// Schema SeekRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SeekRequest {
  subscription : String?
  time : String?
  snapshot : String?
}

///|
/// Schema SeekResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SeekResponse {}
