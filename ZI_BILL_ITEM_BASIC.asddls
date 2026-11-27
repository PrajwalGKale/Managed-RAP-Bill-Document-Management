@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Billing Doc Item'
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_BILL_ITEM_BASIC
  as select from ztable_bill_item
  association to parent ZI_BILL_HEADER_BASIC as _header on $projection.BillID = _header.BillId
{
  key bill_id as BillID,
  key item_no as ItemNO,
      material_id as MaterialId,
      description,
      @Semantics.quantity.unitOfMeasure: 'Uom'
      quantity,
      @Semantics.amount.currencyCode: 'Currency'
      item_amount as ItemAmount,
      currency,
      uom,
      @Semantics.user.createdBy: true
      created_by          as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at          as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by      as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at      as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      
      _header
}
