using { com.logaligroup as entities } from '../db/schema';

service Header {
  entity Header as projection on entities.Header ;
  entity Items  as projection on entities.Items;

  @readonly
  entity VH_Status as projection on entities.Status;

}