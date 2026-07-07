sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"capmproj/test/integration/pages/PODetailsList",
	"capmproj/test/integration/pages/PODetailsObjectPage",
	"capmproj/test/integration/pages/POItemsObjectPage"
], function (JourneyRunner, PODetailsList, PODetailsObjectPage, POItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('capmproj') + '/test/flp.html#app-preview',
        pages: {
			onThePODetailsList: PODetailsList,
			onThePODetailsObjectPage: PODetailsObjectPage,
			onThePOItemsObjectPage: POItemsObjectPage
        },
        async: true
    });

    return runner;
});

