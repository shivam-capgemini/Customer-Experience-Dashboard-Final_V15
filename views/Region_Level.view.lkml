view: Region_Level {
  sql_table_name: `Data Source.'Region Level'` ;;

  : Row {
    label: ""
    type: string
    sql: ${TABLE}.Row ;;
  }
  : Column {
    label: ""
    type: string
    sql: ${TABLE}.Column ;;
  }
  : State {
    label: ""
    type: string
    sql: ${TABLE}.State ;;
  }
  : Abbreviation {
    label: ""
    type: string
    sql: ${TABLE}.Abbreviation ;;
  }
}