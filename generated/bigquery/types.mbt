///|
/// Schema ArrowSchema
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ArrowSchema {
  serialized_schema : String?
}

///|
/// Schema ArrowRecordBatch
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ArrowRecordBatch {
  serialized_record_batch : String?
  row_count : String?
}

///|
/// Schema ArrowSerializationOptions
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ArrowSerializationOptions {
  buffer_compression : String?
  picos_timestamp_precision : String?
}

///|
/// Schema AvroSchema
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AvroSchema {
  schema : String?
}

///|
/// Schema AvroRows
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AvroRows {
  serialized_binary_rows : String?
  row_count : String?
}

///|
/// Schema AvroSerializationOptions
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AvroSerializationOptions {
  enable_display_name_attribute : Bool?
  picos_timestamp_precision : String?
}

///|
/// Schema ProtoSchema
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ProtoSchema {
  proto_descriptor : Json?
}

///|
/// Schema ProtoRows
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ProtoRows {
  serialized_rows : Array[String]?
}

///|
/// Schema TableSchema
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TableSchema {
  fields : Array[TableFieldSchema]?
}

///|
/// Schema TableFieldSchema
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct TableFieldSchema {
  name : String?
  type_ : String?
  mode : String?
  fields : Array[TableFieldSchema]?
  description : String?
  max_length : String?
  precision : String?
  scale : String?
  default_value_expression : String?
  timestamp_precision : Json?
  range_element_type : FieldElementType?
}

///|
/// Schema FieldElementType
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct FieldElementType {
  type_ : String?
}

///|
/// Schema ReadSession
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReadSession {
  name : String?
  expire_time : String?
  data_format : String?
  avro_schema : AvroSchema?
  arrow_schema : ArrowSchema?
  table : String?
  table_modifiers : TableModifiers?
  read_options : TableReadOptions?
  streams : Array[ReadStream]?
  estimated_total_bytes_scanned : String?
  estimated_total_physical_file_size : String?
  estimated_row_count : String?
  trace_id : String?
}

///|
/// Schema TableModifiers
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TableModifiers {
  snapshot_time : String?
}

///|
/// Schema TableReadOptions
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TableReadOptions {
  selected_fields : Array[String]?
  row_restriction : String?
  arrow_serialization_options : ArrowSerializationOptions?
  avro_serialization_options : AvroSerializationOptions?
  sample_percentage : Double?
  response_compression_codec : String?
}

///|
/// Schema ReadStream
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReadStream {
  name : String?
}

///|
/// Schema WriteStream
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct WriteStream {
  name : String?
  type_ : String?
  create_time : String?
  commit_time : String?
  table_schema : TableSchema?
  write_mode : String?
  location : String?
}

///|
/// Schema CreateReadSessionRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateReadSessionRequest {
  parent : String?
  read_session : ReadSession?
  max_stream_count : Int32?
  preferred_min_stream_count : Int32?
}

///|
/// Schema ReadRowsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReadRowsRequest {
  read_stream : String?
  offset : String?
}

///|
/// Schema ThrottleState
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ThrottleState {
  throttle_percent : Int32?
}

///|
/// Schema StreamStats
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StreamStats {
  progress : Progress?
}

///|
/// Schema Progress
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Progress {
  at_response_start : Double?
  at_response_end : Double?
}

///|
/// Schema ReadRowsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ReadRowsResponse {
  avro_rows : AvroRows?
  arrow_record_batch : ArrowRecordBatch?
  row_count : String?
  stats : StreamStats?
  throttle_state : ThrottleState?
  avro_schema : AvroSchema?
  arrow_schema : ArrowSchema?
  uncompressed_byte_size : String?
}

///|
/// Schema SplitReadStreamRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SplitReadStreamRequest {
  name : String?
  fraction : Double?
}

///|
/// Schema SplitReadStreamResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct SplitReadStreamResponse {
  primary_stream : ReadStream?
  remainder_stream : ReadStream?
}

///|
/// Schema CreateWriteStreamRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateWriteStreamRequest {
  parent : String?
  write_stream : WriteStream?
}

///|
/// Schema AppendRowsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AppendRowsRequest {
  write_stream : String?
  offset : Json?
  proto_rows : ProtoData?
  arrow_rows : ArrowData?
  trace_id : String?
  missing_value_interpretations : Map[String, String]?
  default_missing_value_interpretation : String?
}

///|
/// Schema ArrowData
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ArrowData {
  writer_schema : ArrowSchema?
  rows : ArrowRecordBatch?
}

///|
/// Schema ProtoData
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ProtoData {
  writer_schema : ProtoSchema?
  rows : ProtoRows?
}

///|
/// Schema AppendRowsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AppendRowsResponse {
  append_result : AppendResult?
  error : Json?
  updated_schema : TableSchema?
  row_errors : Array[RowError]?
  write_stream : String?
}

///|
/// Schema AppendResult
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AppendResult {
  offset : Json?
}

///|
/// Schema GetWriteStreamRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetWriteStreamRequest {
  name : String?
  view : String?
}

///|
/// Schema BatchCommitWriteStreamsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BatchCommitWriteStreamsRequest {
  parent : String?
  write_streams : Array[String]?
}

///|
/// Schema BatchCommitWriteStreamsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BatchCommitWriteStreamsResponse {
  commit_time : String?
  stream_errors : Array[StorageError]?
}

///|
/// Schema FinalizeWriteStreamRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct FinalizeWriteStreamRequest {
  name : String?
}

///|
/// Schema FinalizeWriteStreamResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct FinalizeWriteStreamResponse {
  row_count : String?
}

///|
/// Schema FlushRowsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct FlushRowsRequest {
  write_stream : String?
  offset : Json?
}

///|
/// Schema FlushRowsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct FlushRowsResponse {
  offset : String?
}

///|
/// Schema StorageError
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StorageError {
  code : String?
  entity : String?
  error_message : String?
}

///|
/// Schema RowError
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RowError {
  index : String?
  code : String?
  message : String?
}
