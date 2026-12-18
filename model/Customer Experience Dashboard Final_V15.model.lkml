
connection: "Data Source"

include: "/views/*.view.lkml"
include: "/dashboards/*.dashboard"

explore: 'User Info' {
  join: 'Region Level' {
    type: left_outer
    sql_on: ${'User Info'.Region} = ${'Region Level'.Abbreviation} ;;
    relationship: one_to_many
  }
}
