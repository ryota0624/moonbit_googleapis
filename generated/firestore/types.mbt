///|
/// Schema Document
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Document {
  name : String?
  fields : Map[String, Value]?
  create_time : String?
  update_time : String?
}

///|
/// Schema Value
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Value {
  null_value : Json?
  boolean_value : Bool?
  integer_value : String?
  double_value : Double?
  timestamp_value : String?
  string_value : String?
  bytes_value : String?
  reference_value : String?
  geo_point_value : Json?
  array_value : ArrayValue?
  map_value : MapValue?
  field_reference_value : String?
  variable_reference_value : String?
  function_value : Function?
  pipeline_value : Pipeline?
}

///|
/// Schema ArrayValue
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ArrayValue {
  values : Array[Value]?
}

///|
/// Schema MapValue
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct MapValue {
  fields : Map[String, Value]?
}

///|
/// Schema Function
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Function {
  name : String?
  args : Array[Value]?
  options : Map[String, Value]?
}

///|
/// Schema Pipeline
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Pipeline {
  stages : Array[Stage]?
}

///|
/// Schema Stage
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Stage {
  name : String?
  args : Array[Value]?
  options : Map[String, Value]?
}

///|
/// Schema AggregationResult
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AggregationResult {
  aggregate_fields : Map[String, Value]?
}

///|
/// Schema BitSequence
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BitSequence {
  bitmap : String?
  padding : Int32?
}

///|
/// Schema BloomFilter
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BloomFilter {
  bits : BitSequence?
  hash_count : Int32?
}

///|
/// Schema DocumentMask
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DocumentMask {
  field_paths : Array[String]?
}

///|
/// Schema Precondition
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Precondition {
  exists : Bool?
  update_time : String?
}

///|
/// Schema TransactionOptions
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TransactionOptions {
  read_only : ReadOnly?
  read_write : ReadWrite?
}

///|
/// Schema ReadWrite
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReadWrite {
  retry_transaction : String?
}

///|
/// Schema ReadOnly
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReadOnly {
  read_time : String?
}

///|
/// Schema ExplainStats
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ExplainStats {
  data : Json?
}

///|
/// Schema StructuredPipeline
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StructuredPipeline {
  pipeline : Pipeline?
  options : Map[String, Value]?
}

///|
/// Schema StructuredQuery
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(where_(rename="where"))), ToJson(rename_fields="camelCase", fields(where_(rename="where"))))
pub(all) struct StructuredQuery {
  select : Projection?
  from : Array[CollectionSelector]?
  where_ : Filter?
  order_by : Array[Order]?
  start_at : Cursor?
  end_at : Cursor?
  offset : Int32?
  limit : Int32?
  find_nearest : FindNearest?
}

///|
/// Schema CollectionSelector
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CollectionSelector {
  collection_id : String?
  all_descendants : Bool?
}

///|
/// Schema Filter
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Filter {
  composite_filter : CompositeFilter?
  field_filter : FieldFilter?
  unary_filter : UnaryFilter?
}

///|
/// Schema CompositeFilter
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CompositeFilter {
  op : String?
  filters : Array[Filter]?
}

///|
/// Schema FieldFilter
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct FieldFilter {
  field : FieldReference?
  op : String?
  value : Value?
}

///|
/// Schema UnaryFilter
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UnaryFilter {
  op : String?
  field : FieldReference?
}

///|
/// Schema Order
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Order {
  field : FieldReference?
  direction : String?
}

///|
/// Schema FieldReference
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct FieldReference {
  field_path : String?
}

///|
/// Schema Projection
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Projection {
  fields : Array[FieldReference]?
}

///|
/// Schema FindNearest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct FindNearest {
  vector_field : FieldReference?
  query_vector : Value?
  distance_measure : String?
  limit : Int32?
  distance_result_field : String?
  distance_threshold : Json?
}

///|
/// Schema StructuredAggregationQuery
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StructuredAggregationQuery {
  structured_query : StructuredQuery?
  aggregations : Array[Aggregation]?
}

///|
/// Schema Aggregation
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(alias_(rename="alias"))), ToJson(rename_fields="camelCase", fields(alias_(rename="alias"))))
pub(all) struct Aggregation {
  count : Count?
  sum : Sum?
  avg : Avg?
  alias_ : String?
}

///|
/// Schema Count
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Count {
  up_to : Json?
}

///|
/// Schema Sum
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Sum {
  field : FieldReference?
}

///|
/// Schema Avg
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Avg {
  field : FieldReference?
}

///|
/// Schema Cursor
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Cursor {
  values : Array[Value]?
  before : Bool?
}

///|
/// Schema ExplainOptions
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ExplainOptions {
  analyze : Bool?
}

///|
/// Schema ExplainMetrics
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ExplainMetrics {
  plan_summary : PlanSummary?
  execution_stats : ExecutionStats?
}

///|
/// Schema PlanSummary
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PlanSummary {
  indexes_used : Array[Json]?
}

///|
/// Schema ExecutionStats
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ExecutionStats {
  results_returned : String?
  execution_duration : String?
  read_operations : String?
  debug_stats : Json?
}

///|
/// Schema Write
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Write {
  update : Document?
  delete : String?
  transform : DocumentTransform?
  update_mask : DocumentMask?
  update_transforms : Array[FieldTransform]?
  current_document : Precondition?
}

///|
/// Schema DocumentTransform
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DocumentTransform {
  document : String?
  field_transforms : Array[FieldTransform]?
}

///|
/// Schema FieldTransform
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct FieldTransform {
  field_path : String?
  set_to_server_value : String?
  increment : Value?
  maximum : Value?
  minimum : Value?
  append_missing_elements : ArrayValue?
  remove_all_from_array : ArrayValue?
}

///|
/// Schema WriteResult
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct WriteResult {
  update_time : String?
  transform_results : Array[Value]?
}

///|
/// Schema DocumentChange
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DocumentChange {
  document : Document?
  target_ids : Array[Int32]?
  removed_target_ids : Array[Int32]?
}

///|
/// Schema DocumentDelete
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DocumentDelete {
  document : String?
  removed_target_ids : Array[Int32]?
  read_time : String?
}

///|
/// Schema DocumentRemove
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DocumentRemove {
  document : String?
  removed_target_ids : Array[Int32]?
  read_time : String?
}

///|
/// Schema ExistenceFilter
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ExistenceFilter {
  target_id : Int32?
  count : Int32?
  unchanged_names : BloomFilter?
}

///|
/// Schema GetDocumentRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetDocumentRequest {
  name : String?
  mask : DocumentMask?
  transaction : String?
  read_time : String?
}

///|
/// Schema ListDocumentsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListDocumentsRequest {
  parent : String?
  collection_id : String?
  page_size : Int32?
  page_token : String?
  order_by : String?
  mask : DocumentMask?
  transaction : String?
  read_time : String?
  show_missing : Bool?
}

///|
/// Schema ListDocumentsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListDocumentsResponse {
  documents : Array[Document]?
  next_page_token : String?
}

///|
/// Schema CreateDocumentRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateDocumentRequest {
  parent : String?
  collection_id : String?
  document_id : String?
  document : Document?
  mask : DocumentMask?
}

///|
/// Schema UpdateDocumentRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateDocumentRequest {
  document : Document?
  update_mask : DocumentMask?
  mask : DocumentMask?
  current_document : Precondition?
}

///|
/// Schema DeleteDocumentRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteDocumentRequest {
  name : String?
  current_document : Precondition?
}

///|
/// Schema BatchGetDocumentsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BatchGetDocumentsRequest {
  database : String?
  documents : Array[String]?
  mask : DocumentMask?
  transaction : String?
  new_transaction : TransactionOptions?
  read_time : String?
}

///|
/// Schema BatchGetDocumentsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BatchGetDocumentsResponse {
  found : Document?
  missing : String?
  transaction : String?
  read_time : String?
}

///|
/// Schema BeginTransactionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BeginTransactionRequest {
  database : String?
  options : TransactionOptions?
}

///|
/// Schema BeginTransactionResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BeginTransactionResponse {
  transaction : String?
}

///|
/// Schema CommitRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CommitRequest {
  database : String?
  writes : Array[Write]?
  transaction : String?
}

///|
/// Schema CommitResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CommitResponse {
  write_results : Array[WriteResult]?
  commit_time : String?
}

///|
/// Schema RollbackRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RollbackRequest {
  database : String?
  transaction : String?
}

///|
/// Schema RunQueryRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RunQueryRequest {
  parent : String?
  structured_query : StructuredQuery?
  transaction : String?
  new_transaction : TransactionOptions?
  read_time : String?
  explain_options : ExplainOptions?
}

///|
/// Schema RunQueryResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RunQueryResponse {
  transaction : String?
  document : Document?
  read_time : String?
  skipped_results : Int32?
  done : Bool?
  explain_metrics : ExplainMetrics?
}

///|
/// Schema ExecutePipelineRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ExecutePipelineRequest {
  database : String?
  structured_pipeline : StructuredPipeline?
  transaction : String?
  new_transaction : TransactionOptions?
  read_time : String?
}

///|
/// Schema ExecutePipelineResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ExecutePipelineResponse {
  transaction : String?
  results : Array[Document]?
  execution_time : String?
  explain_stats : ExplainStats?
}

///|
/// Schema RunAggregationQueryRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RunAggregationQueryRequest {
  parent : String?
  structured_aggregation_query : StructuredAggregationQuery?
  transaction : String?
  new_transaction : TransactionOptions?
  read_time : String?
  explain_options : ExplainOptions?
}

///|
/// Schema RunAggregationQueryResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RunAggregationQueryResponse {
  result : AggregationResult?
  transaction : String?
  read_time : String?
  explain_metrics : ExplainMetrics?
}

///|
/// Schema PartitionQueryRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PartitionQueryRequest {
  parent : String?
  structured_query : StructuredQuery?
  partition_count : String?
  page_token : String?
  page_size : Int32?
  read_time : String?
}

///|
/// Schema PartitionQueryResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PartitionQueryResponse {
  partitions : Array[Cursor]?
  next_page_token : String?
}

///|
/// Schema WriteRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct WriteRequest {
  database : String?
  stream_id : String?
  writes : Array[Write]?
  stream_token : String?
  labels : Map[String, String]?
}

///|
/// Schema WriteResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct WriteResponse {
  stream_id : String?
  stream_token : String?
  write_results : Array[WriteResult]?
  commit_time : String?
}

///|
/// Schema ListenRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListenRequest {
  database : String?
  add_target : Target?
  remove_target : Int32?
  labels : Map[String, String]?
}

///|
/// Schema ListenResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListenResponse {
  target_change : TargetChange?
  document_change : DocumentChange?
  document_delete : DocumentDelete?
  document_remove : DocumentRemove?
  filter : ExistenceFilter?
}

///|
/// Schema Target
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Target {
  query : QueryTarget?
  documents : DocumentsTarget?
  resume_token : String?
  read_time : String?
  target_id : Int32?
  once : Bool?
  expected_count : Int32?
}

///|
/// Schema DocumentsTarget
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DocumentsTarget {
  documents : Array[String]?
}

///|
/// Schema QueryTarget
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct QueryTarget {
  parent : String?
  structured_query : StructuredQuery?
}

///|
/// Schema TargetChange
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TargetChange {
  target_change_type : String?
  target_ids : Array[Int32]?
  cause : Json?
  resume_token : String?
  read_time : String?
}

///|
/// Schema ListCollectionIdsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListCollectionIdsRequest {
  parent : String?
  page_size : Int32?
  page_token : String?
  read_time : String?
}

///|
/// Schema ListCollectionIdsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListCollectionIdsResponse {
  collection_ids : Array[String]?
  next_page_token : String?
}

///|
/// Schema BatchWriteRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BatchWriteRequest {
  database : String?
  writes : Array[Write]?
  labels : Map[String, String]?
}

///|
/// Schema BatchWriteResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BatchWriteResponse {
  write_results : Array[WriteResult]?
  status : Array[Json]?
}
