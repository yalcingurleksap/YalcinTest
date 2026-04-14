@EndUserText.label: 'Sales Order - RAP Projection View'
@AccessControl.authorizationCheck: #NOT_REQUIRED

@UI.headerInfo: {
  typeName:       'Sales Order',
  typeNamePlural: 'Sales Orders',
  title:          { type: #STANDARD, value: 'SalesOrderID' },
  description:    { type: #STANDARD, value: 'Description'  }
}

@Search.searchable: true
define root view entity ZC_RAP_SALESORDER
  provider contract transactional_query
  as projection on ZI_RAP_SALESORDER
{
      @UI.facet: [
        { id:             'GeneralData',
          purpose:        #STANDARD,
          type:           #IDENTIFICATION_REFERENCE,
          label:          'General Data',
          position:       10 }
      ]

  key SalesOrderID,

      @UI.identification: [{ position: 10 }]
      @UI.selectionField: [{ position: 10 }]
      @Search.defaultSearchElement: true
      CustomerID,

      @UI.identification: [{ position: 20 }]
      @UI.selectionField: [{ position: 20 }]
      CompanyCode,

      @UI.identification: [{ position: 30 }]
      SalesOrg,

      @UI.identification: [{ position: 40 }]
      @UI.selectionField: [{ position: 40 }]
      OrderDate,

      @UI.identification: [{ position: 50 }]
      DeliveryDate,

      @UI.identification: [{ position: 60 }]
      NetAmount,

      @UI.identification: [{ position: 70 }]
      Currency,

      @UI.identification:  [{ position: 80 }]
      @UI.lineItem:        [{ position: 80, label: 'Status' }]
      OverallStatus,

      @UI.identification: [{ position: 90 }]
      Description,

      LastChangedAt,
      CreatedAt,
      CreatedBy
}
