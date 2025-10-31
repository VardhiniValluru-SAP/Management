sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"management/risk/test/integration/pages/RiskList",
	"management/risk/test/integration/pages/RiskObjectPage"
], function (JourneyRunner, RiskList, RiskObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('management/risk') + '/test/flpSandbox.html#managementrisk-tile',
        pages: {
			onTheRiskList: RiskList,
			onTheRiskObjectPage: RiskObjectPage
        },
        async: true
    });

    return runner;
});

