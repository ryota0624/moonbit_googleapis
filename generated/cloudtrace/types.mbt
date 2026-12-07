///|
/// Schema Span
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Span {
  name : String?
  span_id : String?
  parent_span_id : String?
  display_name : TruncatableString?
  start_time : String?
  end_time : String?
  attributes : Attributes?
  stack_trace : StackTrace?
  time_events : TimeEvents?
  links : Links?
  status : Json?
  same_process_as_parent_span : Bool?
  child_span_count : Int32?
  span_kind : String?
}

///|
/// Schema Attributes
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Attributes {
  attribute_map : Map[String, AttributeValue]?
  dropped_attributes_count : Int32?
}

///|
/// Schema TimeEvent
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TimeEvent {
  time : String?
  annotation : Annotation?
  message_event : MessageEvent?
}

///|
/// Schema Annotation
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Annotation {
  description : TruncatableString?
  attributes : Attributes?
}

///|
/// Schema MessageEvent
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct MessageEvent {
  type_ : String?
  id : String?
  uncompressed_size_bytes : String?
  compressed_size_bytes : String?
}

///|
/// Schema TimeEvents
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TimeEvents {
  time_event : Array[TimeEvent]?
  dropped_annotations_count : Int32?
  dropped_message_events_count : Int32?
}

///|
/// Schema Link
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(type_(rename="type"))), ToJson(rename_fields="camelCase", fields(type_(rename="type"))))
pub(all) struct Link {
  trace_id : String?
  span_id : String?
  type_ : String?
  attributes : Attributes?
}

///|
/// Schema Links
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Links {
  link : Array[Link]?
  dropped_links_count : Int32?
}

///|
/// Schema AttributeValue
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AttributeValue {
  string_value : TruncatableString?
  int_value : String?
  bool_value : Bool?
}

///|
/// Schema StackTrace
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StackTrace {
  stack_frames : StackFrames?
  stack_trace_hash_id : String?
}

///|
/// Schema StackFrame
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StackFrame {
  function_name : TruncatableString?
  original_function_name : TruncatableString?
  file_name : TruncatableString?
  line_number : String?
  column_number : String?
  load_module : Module?
  source_version : TruncatableString?
}

///|
/// Schema StackFrames
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StackFrames {
  frame : Array[StackFrame]?
  dropped_frames_count : Int32?
}

///|
/// Schema Module
#derive(Eq, Debug, FromJson(rename_fields="camelCase", fields(module_(rename="module"))), ToJson(rename_fields="camelCase", fields(module_(rename="module"))))
pub(all) struct Module {
  module_ : TruncatableString?
  build_id : TruncatableString?
}

///|
/// Schema TruncatableString
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct TruncatableString {
  value : String?
  truncated_byte_count : Int32?
}

///|
/// Schema BatchWriteSpansRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct BatchWriteSpansRequest {
  name : String?
  spans : Array[Span]?
}
