@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order - RAP Interface View'
@ObjectModel.usageType: {
  serviceQuality: #X,
  sizeCategory:   #S,
  dataClass:      #MIXED
}
define root view entity ZI_RAP_SALESORDER
  as select from zsap_salesorder as SalesOrder
{
  key SalesOrder.sales_order_id   as SalesOrderID,
      SalesOrder.customer_id      as CustomerID,
      SalesOrder.company_code     as CompanyCode,
      SalesOrder.sales_org        as SalesOrg,
      SalesOrder.order_date       as OrderDate,
      SalesOrder.delivery_date    as DeliveryDate,
      SalesOrder.net_amount       as NetAmount,
      SalesOrder.currency         as Currency,
      SalesOrder.overall_status   as OverallStatus,
      SalesOrder.description      as Description,

      @Semantics.systemDateTime.lastChangedAt: true
      SalesOrder.last_changed_at  as LastChangedAt,

      @Semantics.systemDateTime.createdAt: true
      SalesOrder.created_at       as CreatedAt,

      @Semantics.user.createdBy: true
      SalesOrder.created_by       as CreatedBy
}
