///|
/// Schema Bucket
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Bucket {
  acl : Array[BucketAccessControl]?
  billing : Json?
  cors : Array[Json]?
  custom_placement_config : Json?
  default_event_based_hold : Bool?
  default_object_acl : Array[ObjectAccessControl]?
  encryption : Json?
  etag : String?
  hierarchical_namespace : Json?
  iam_configuration : Json?
  id : String?
  ip_filter : Json?
  kind : String?
  labels : Json?
  lifecycle : Json?
  autoclass : Json?
  location : String?
  location_type : String?
  logging : Json?
  generation : String?
  metageneration : String?
  name : String?
  owner : Json?
  project_number : String?
  retention_policy : Json?
  object_retention : Json?
  rpo : String?
  self_link : String?
  soft_delete_policy : Json?
  storage_class : String?
  time_created : String?
  updated : String?
  soft_delete_time : String?
  hard_delete_time : String?
  versioning : Json?
  website : Json?
  satisfies_p_z_s : Bool?
  satisfies_p_z_i : Bool?
}

///|
/// Schema AdvanceRelocateBucketOperationRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AdvanceRelocateBucketOperationRequest {
  ttl : String?
  expire_time : String?
}

///|
/// Schema AnywhereCache
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AnywhereCache {
  kind : String?
  id : String?
  self_link : String?
  bucket : String?
  anywhere_cache_id : String?
  zone : String?
  state : String?
  create_time : String?
  update_time : String?
  ttl : String?
  admission_policy : String?
  pending_update : Bool?
  ingest_on_write : Bool?
}

///|
/// Schema AnywhereCaches
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AnywhereCaches {
  kind : String?
  next_page_token : String?
  items : Array[AnywhereCache]?
}

///|
/// Schema RapidCache
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RapidCache {
  kind : String?
  id : String?
  self_link : String?
  bucket : String?
  rapid_cache_id : String?
  zone : String?
  state : String?
  create_time : String?
  update_time : String?
  ttl : String?
  admission_policy : String?
  pending_update : Bool?
  ingest_on_write : Bool?
  cache_type : String?
}

///|
/// Schema RapidCaches
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RapidCaches {
  kind : String?
  next_page_token : String?
  items : Array[RapidCache]?
}

///|
/// Schema BucketAccessControl
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BucketAccessControl {
  bucket : String?
  domain : String?
  email : String?
  entity : String?
  entity_id : String?
  etag : String?
  id : String?
  kind : String?
  project_team : Json?
  role : String?
  self_link : String?
}

///|
/// Schema BucketAccessControls
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BucketAccessControls {
  items : Array[BucketAccessControl]?
  kind : String?
}

///|
/// Schema BucketStorageLayout
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BucketStorageLayout {
  bucket : String?
  custom_placement_config : Json?
  hierarchical_namespace : Json?
  kind : String?
  location : String?
  location_type : String?
  rapid_cache_info : Json?
}

///|
/// Schema Buckets
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(unreachable_(rename="unreachable"))), ToJson(rename_fields="camelCase", fields(unreachable_(rename="unreachable"))))
pub(all) struct Buckets {
  items : Array[Bucket]?
  kind : String?
  next_page_token : String?
  unreachable_ : Array[String]?
}

///|
/// Schema ComposeRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ComposeRequest {
  destination : Object?
  kind : String?
  source_objects : Array[Json]?
  delete_source_objects : Bool?
}

///|
/// Schema Folder
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Folder {
  bucket : String?
  id : String?
  kind : String?
  metageneration : String?
  name : String?
  self_link : String?
  create_time : String?
  update_time : String?
  pending_rename_info : Json?
}

///|
/// Schema Folders
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Folders {
  items : Array[Folder]?
  kind : String?
  next_page_token : String?
}

///|
/// Schema Expr
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Expr {
  description : String?
  expression : String?
  location : String?
  title : String?
}

///|
/// Schema GoogleLongrunningOperation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GoogleLongrunningOperation {
  done : Bool?
  error : GoogleRpcStatus?
  metadata : Json?
  name : String?
  response : Json?
  self_link : String?
  kind : String?
}

///|
/// Schema GoogleLongrunningListOperationsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GoogleLongrunningListOperationsResponse {
  next_page_token : String?
  operations : Array[GoogleLongrunningOperation]?
  kind : String?
}

///|
/// Schema GoogleRpcStatus
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GoogleRpcStatus {
  code : Int32?
  details : Array[Json]?
  message : String?
}

///|
/// Schema HmacKey
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct HmacKey {
  kind : String?
  metadata : HmacKeyMetadata?
  secret : String?
}

///|
/// Schema HmacKeyMetadata
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct HmacKeyMetadata {
  access_id : String?
  etag : String?
  id : String?
  kind : String?
  project_id : String?
  self_link : String?
  service_account_email : String?
  state : String?
  time_created : String?
  updated : String?
}

///|
/// Schema HmacKeysMetadata
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct HmacKeysMetadata {
  items : Array[HmacKeyMetadata]?
  kind : String?
  next_page_token : String?
}

///|
/// Schema ManagedFolder
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ManagedFolder {
  bucket : String?
  id : String?
  kind : String?
  metageneration : String?
  name : String?
  self_link : String?
  create_time : String?
  update_time : String?
  rapid_cache_config : RapidCacheConfig?
}

///|
/// Schema RapidCacheConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RapidCacheConfig {
  policies : Json?
}

///|
/// Schema RapidCachePolicy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RapidCachePolicy {
  rapid_cache_id : String?
  ingest_on_write : String?
}

///|
/// Schema ManagedFolders
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ManagedFolders {
  items : Array[ManagedFolder]?
  kind : String?
  next_page_token : String?
}

///|
/// Schema Notification
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Notification {
  custom_attributes : Json?
  etag : String?
  event_types : Array[String]?
  id : String?
  kind : String?
  object_name_prefix : String?
  payload_format : String?
  self_link : String?
  topic : String?
}

///|
/// Schema Notifications
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Notifications {
  items : Array[Notification]?
  kind : String?
}

///|
/// Schema Object
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Object {
  acl : Array[ObjectAccessControl]?
  bucket : String?
  cache_control : String?
  component_count : Int32?
  content_disposition : String?
  content_encoding : String?
  content_language : String?
  content_type : String?
  crc32c : String?
  custom_time : String?
  customer_encryption : Json?
  etag : String?
  event_based_hold : Bool?
  generation : String?
  id : String?
  kind : String?
  kms_key_name : String?
  md5_hash : String?
  media_link : String?
  metadata : Json?
  contexts : Json?
  restore_token : String?
  metageneration : String?
  name : String?
  owner : Json?
  retention_expiration_time : String?
  retention : Json?
  self_link : String?
  size : String?
  storage_class : String?
  temporary_hold : Bool?
  time_created : String?
  time_deleted : String?
  time_finalized : String?
  soft_delete_time : String?
  hard_delete_time : String?
  time_storage_class_updated : String?
  updated : String?
  zonal_availability_info : Json?
}

///|
/// Schema ObjectAccessControl
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ObjectAccessControl {
  bucket : String?
  domain : String?
  email : String?
  entity : String?
  entity_id : String?
  etag : String?
  generation : String?
  id : String?
  kind : String?
  object : String?
  project_team : Json?
  role : String?
  self_link : String?
}

///|
/// Schema ObjectAccessControls
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ObjectAccessControls {
  items : Array[ObjectAccessControl]?
  kind : String?
}

///|
/// Schema ObjectCustomContextPayload
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ObjectCustomContextPayload {
  value : String?
  create_time : String?
  update_time : String?
  extended_data_type_url : String?
}

///|
/// Schema Objects
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Objects {
  items : Array[Object]?
  kind : String?
  next_page_token : String?
  prefixes : Array[String]?
}

///|
/// Schema Policy
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Policy {
  bindings : Array[Json]?
  etag : String?
  kind : String?
  resource_id : String?
  version : Int32?
}

///|
/// Schema RelocateBucketRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RelocateBucketRequest {
  destination_location : String?
  destination_custom_placement_config : Json?
  validate_only : Bool?
  destination_kms_key_name : String?
}

///|
/// Schema RewriteResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RewriteResponse {
  done : Bool?
  kind : String?
  object_size : String?
  resource : Object?
  rewrite_token : String?
  total_bytes_rewritten : String?
}

///|
/// Schema ServiceAccount
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ServiceAccount {
  email_address : String?
  kind : String?
}

///|
/// Schema TestIamPermissionsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TestIamPermissionsResponse {
  kind : String?
  permissions : Array[String]?
}

///|
/// Schema BulkRestoreObjectsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BulkRestoreObjectsRequest {
  allow_overwrite : Bool?
  soft_deleted_after_time : String?
  soft_deleted_before_time : String?
  match_globs : Array[String]?
  copy_source_acl : Bool?
  created_after_time : String?
  created_before_time : String?
}

///|
/// Schema ObjectFullContext
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct ObjectFullContext {
  kind : String?
  type_ : String?
  key : String?
  value : String?
  create_time : String?
  update_time : String?
  extended_data : Json?
}
