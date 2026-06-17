using { BusinessPartnerA2X } from './external/BusinessPartnerA2X.cds';
using { RiskManagement as my } from '../db/schema.cds';

@(requires: 'authenticated-user')
@path : '/service/RiskManagementService'
service RiskManagementService {

    @cds.redirection.target
    @odata.draft.enabled
    @(restrict: [
        { grant: 'READ', to: 'RiskViewer' },
        { grant: '*', to: 'RiskManager' }
    ])
    entity Risks as projection on my.Risks;

    @cds.redirection.target
    @odata.draft.enabled
    @(restrict: [
        { grant: 'READ', to: 'RiskViewer' },
        { grant: '*', to: 'RiskManager' }
    ])
    entity Mitigations as projection on my.Mitigations;

    @readonly
    @cds.redirection.target
    entity A_BusinessPartner as projection on BusinessPartnerA2X.A_BusinessPartner {
        key BusinessPartner,
        Customer,
        Supplier,
        BusinessPartnerCategory,
        BusinessPartnerFullName,
        BusinessPartnerIsBlocked
    };
}