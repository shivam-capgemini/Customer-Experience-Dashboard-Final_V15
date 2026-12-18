view: User_Info {
  sql_table_name: `Data Source.'User Info'` ;;

  : Userid {
    label: ""
    type: string
    sql: ${TABLE}.Userid ;;
  }
  : User_Type {
    label: ""
    type: string
    sql: ${TABLE}.`User Type` ;;
  }
  : Account_Tier {
    label: ""
    type: string
    sql: ${TABLE}.`Account Tier` ;;
  }
  : Region {
    label: ""
    type: string
    sql: ${TABLE}.Region ;;
  }
}