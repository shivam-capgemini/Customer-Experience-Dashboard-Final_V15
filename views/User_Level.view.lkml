view: User_Level {
  sql_table_name: `Data Source.'User Level'` ;;

  : Date {
    label: ""
    type: string
    sql: ${TABLE}.Date ;;
  }
  : Channel {
    label: ""
    type: string
    sql: ${TABLE}.Channel ;;
  }
  : Userid {
    label: ""
    type: string
    sql: ${TABLE}.Userid ;;
  }
  : Cohort {
    label: ""
    type: string
    sql: ${TABLE}.Cohort ;;
  }
  : Survey_Name {
    label: ""
    type: string
    sql: ${TABLE}.`Survey Name` ;;
  }
  : Product {
    label: ""
    type: string
    sql: ${TABLE}.Product ;;
  }
  : Journey_Stage {
    label: ""
    type: string
    sql: ${TABLE}.`Journey Stage` ;;
  }
  : Response {
    label: ""
    type: string
    sql: ${TABLE}.Response ;;
  }
  : CSAT {
    label: ""
    type: string
    sql: ${TABLE}.CSAT ;;
  }
  : NPS {
    label: ""
    type: string
    sql: ${TABLE}.NPS ;;
  }
  : CES {
    label: ""
    type: string
    sql: ${TABLE}.CES ;;
  }
  : Comments {
    label: ""
    type: string
    sql: ${TABLE}.Comments ;;
  }
  measure: avg_cp_nps {
    label: "Avg CP NPS"
    type: number
    sql: AVG(if ${Calculation_2539185804880486402}=True THEN ${NPS} END) ;;
  }
  measure: avg_cp_csat {
    label: "Avg CP CSAT"
    type: number
    sql: AVG(if ${Calculation_2539185804880486402}=True THEN ${CSAT} END) ;;
  }
  measure: avg_pp_ces {
    label: "Avg PP CES"
    type: number
    sql: AVG(if ${Calculation_2539185804880736259}=True THEN ${CES} END) ;;
  }
  measure: avg_pp_csat {
    label: "Avg PP CSAT"
    type: number
    sql: AVG(if ${Calculation_2539185804880736259}=True THEN ${CSAT} END) ;;
  }
  measure: avg_pp_nps {
    label: "Avg PP NPS"
    type: number
    sql: AVG(if ${Calculation_2539185804880736259}=True THEN ${NPS} END) ;;
  }
  measure: pp_total_surveys {
    label: "PP total surveys"
    type: number
    sql: COUNT(if ${Calculation_2539185804880736259}=True THEN ${Userid} END) ;;
  }
  measure: cp_total_surveys_2 {
    label: "CP total surveys 2"
    type: number
    sql: COUNT(if ${Calculation_2539185804880486402}=True THEN ${Userid} END) ;;
  }
  measure: total_surveys_sent {
    label: "Total Surveys Sent"
    type: number
    sql: COUNT(if ${Calculation_2539185804880486402}=True THEN ${Userid} END) ;;
  }
  dimension: cp_flag {
    label: "CP flag"
    type: yesno
    sql: CASE WHEN ${Date}>= ${Parameters}.${Parameter 1} AND ${Date}<=${Parameters}.${Parameter 2} THEN True END ;;
  }
  dimension: pp_flag {
    label: "PP flag"
    type: yesno
    sql: CASE WHEN ${Date}>= ${Parameters}.${CP from} AND ${Date}<=${Parameters}.${CP to} THEN True END ;;
  }
  measure: cp_total_surveys {
    label: "CP total surveys"
    type: number
    sql: COUNT(if ${Calculation_2539185804880486402}=True THEN ${Userid} END) ;;
  }
  measure: total_cp_responses {
    label: "Total CP Responses"
    type: number
    sql: SUM(if ${Calculation_2539185804880486402}=True THEN ${Response} END) ;;
  }
  measure: avg_cp_ces {
    label: "Avg CP CES"
    type: number
    sql: AVG(if ${Calculation_2539185804880486402}=True THEN ${CES} END) ;;
  }
  measure: customer_feedback {
    label: "Customer Feedback"
    type: number
    sql: (${NPS}+${CSAT}+${CES}) / NULLIF(3, 0) ;;
  }
  measure: max_feedback {
    label: "Max Feedback"
    type: string
    sql: CASE WHEN ${Calculation_277534370180927488}=1 THEN MAX(${Journey Stage}) END ;;
  }
  measure: min_feedback {
    label: "Min Feedback"
    type: string
    sql: CASE WHEN ${Journey Feedback Rank}=1 THEN MIN(${Journey Stage}) END ;;
  }
  measure: total_responses {
    label: "Total Responses"
    type: number
    sql: SUM(if ${Calculation_2539185804880486402}=True THEN ${Response} END) ;;
  }
  measure: total_pp_responses {
    label: "Total PP Responses"
    type: number
    sql: SUM(if ${Calculation_2539185804880736259}=True THEN ${Response} END) ;;
  }
}