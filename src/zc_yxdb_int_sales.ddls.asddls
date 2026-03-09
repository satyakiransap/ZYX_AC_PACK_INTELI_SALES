@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZYX_PRJ_INT_SALES'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_YXDB_INT_SALES
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_YXDB_INT_SALES
  association [1..1] to ZR_YXDB_INT_SALES as _BaseEntity on $projection.UUID = _BaseEntity.UUID and $projection.CUSTOMERID = _BaseEntity.CUSTOMERID
{
  key UUID,
  key CustomerID,
  Amount,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  Currency,
  DocumentDate,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChanged,
  _BaseEntity
}
