# Managed-RAP-Bill-Document-Management
Developed an SAP Fiori application featuring a List Report and Object Page to display Bill Document data. 
The List Report provides an overview of Bill Document Header records, with navigation to a detailed Object Page comprising two sections (facets): Header and Item.
The Header section presents the master data of the selected Bill Document, while the Item section displays its associated transactional records. 
![SAP RAP Billing Document Management](images/billing-management-overview.png)

Technical implementation:
1. Interface/Basic CDS Views: I first created two root interface CDS views, one for Header and another
for Item. These views retrieve the required data from the underlying database tables.

2. Projection/Consumption CDS Views: On top of the interface views, I created projection CDS views
for both Header and Item to expose the required data for the application.

3. Metadata Extensions: I created metadata extensions for both entities on top of consumption view of
header and item to define UI-related annotations, such as filters, column positions, labels, and the
Object Page layout.

4. Behavior Definitions: I created one behavior definitions for the Header and Item entities and
configured the application using the managed RAP scenario. I also defined the required CRUD
operations, field mappings, and authorization methods.

5. Behavior Implementation: I created the behavior implementation class to implement the required
authorization logic, including instance-level and global authorization checks.

6. Service Definition and Service Binding: Finally, I created a service definition to expose the projection
views and a service binding with OData V2 service type and protocol https to publish the service for the
Fiori application.
After publishing the service, I launched the application through the preview. The List Report displays
the Bill Document records with filter options. When a user selects a record, the application navigates to
the Object Page, where the Header and Item sections display the corresponding data.

Reflection : 
This is a personal RAP application that I developed independently to strengthen my practical
understanding of RAP and Fiori Elements.
