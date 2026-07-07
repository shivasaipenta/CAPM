module.exports = cds.service.impl(async function () {

    // step 1: get the entity from the service
    const { EmployeeDetails, PODetails } = this.entities;
    const { uuid } = cds.utils;

    // step 2: add the event handler for the entity
    this.before('UPDATE', EmployeeDetails, (req, res) => {

        console.log("salary amount " + req.data.salaryAmount);

        if (parseFloat(req.data.salaryAmount) > 10000) {
            req.error(400, "Salary amount cannot be greater than 10000");
        }

    });

    this.on('increasedPrice', async (request, response) => {

        try {

            // step1: get the id from params
            const ID = request.params[0];

            // step 2: declaring the transaction component to do CRUD
            const transaction = cds.tx(request);

            // step 3: perform update transaction in the database
            var response = await transaction.update(PODetails).with({
                GROSS_AMOUNT: { '+=': 1000 },
                NET_AMOUNT: { '+=': 1000 },
                TAX_AMOUNT: { '+=': 1000 }
            }).where(ID);

            // step 4: get the response from the read entities
            //  await transaction.run(
            //     SELECT.from(PODetails).where(ID)
            // );

            // step 5: return the response
            return response;

        } catch (error) {

            return 'error ' + error.toString();

        }

    });

    this.on('largestOrder', async (request, response) => {

        try {

            // step1: declaring the transaction component to do CRUD
            const transaction = cds.tx(request);

            // step2: read the data from database
            const response = await transaction
                .read(PODetails)
                .orderBy({ GROSS_AMOUNT: 'desc' })
                .limit(1);

            // return response
            return response;

        } catch (error) {

            return 'error ' + error.toString();

        }

    });

    this.on("createEmployee", async (request, response) => {

        try {

            const {
                nameFirst,
                nameMiddle,
                nameLast,
                nameInitials,
                gender,
                language,
                phone,
                email,
                loginName,
                salaryAmount,
                accountNumber,
                bankId,
                bankName
            } = request.data,
            id = uuid();

            // let or var - to declare a variable
            let finalResponse = undefined;

            let entryToBeCreated = {
                ID: id,
                nameFirst: nameFirst,
                nameMiddle: nameMiddle,
                nameLast: nameLast,
                nameInitials: nameInitials,
                gender: gender,
                language: language,
                phone: phone,
                email: email,
                loginName: loginName,
                salaryAmount: salaryAmount,
                accountNumber: accountNumber,
                bankId: bankId,
                bankName: bankName
            };

            let insertedData = await cds.run(INSERT.into('POCAP_DB_MASTER_EMPLOYEES').entries([entryToBeCreated]));

            let createdData = await cds.run(SELECT.from('POCAP_DB_MASTER_EMPLOYEES').where({ ID: id }));

            finalResponse = {
                statusCode: '200',
                message: 'Employee record has been created',
                data: createdData
            };

            return finalResponse;

        } catch (error) {

            return "Error " + error.toString();

        }

    });

    
    this.on("getProducts", async (request, response) => {

        try {

            let tempCode = request.req.params.splat[1];
            tempCode = tempCode.split("'")[1];
            let finalResponse = undefined;
            
            finalResponse = await cds.run(SELECT.from('POCAP_DB_MASTER_PRODUCT').columns('PRODUCT_ID', 'TYPE_CODE', 'CATEGORY', 'DESCRIPTION', 'PRICE', 'CURRENCY_CODE').where({ CURRENCY_CODE: tempCode }));
        
            return {
                response: finalResponse
            }
        }
        catch (error) {

            return "Error " + error.toString();

        }
    });

});
