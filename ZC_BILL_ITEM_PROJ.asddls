@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View of Billing Doc Item'
@Metadata.allowExtensions: true
define view entity ZC_BILL_ITEM_PROJ
  as projection on ZI_BILL_ITEM_BASIC
{
  key BillID,
  key ItemNO,
      MaterialId,
      description,
      quantity,
      ItemAmount,
      currency,
      uom,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      /* Associations */
      _header : redirected to parent zc_billheader_PROJ
}
