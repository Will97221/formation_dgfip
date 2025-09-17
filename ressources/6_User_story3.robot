*** Settings ***
Documentation    User story3
Metadata         ID                           6
Metadata         Automation priority          1
Metadata         Test case importance         Low
Resource         squash_resources.resource
Library          squash_tf.TFParamService
Test Setup       Test Setup
Test Teardown    Test Teardown


*** Test Cases ***
User story3
    [Documentation]    User story3

    &{dataset} =    Retrieve Dataset

    Given il y a "${dataset}[start]" concombres
    When je cuisine "${dataset}[cuisine]" concombres
    Then il me reste "${dataset}[a_la_fin]" concombres


*** Keywords ***
Test Setup
    [Documentation]    test setup
    ...                You can define the ${TEST_SETUP} variable with a keyword for setting up all your tests.
    ...                You can define the ${TEST_6_SETUP} variable with a keyword for setting up this specific test.
    ...                If both are defined, ${TEST_6_SETUP} will be run after ${TEST_SETUP}.

    ${TEST_SETUP_VALUE} =      Get Variable Value    ${TEST_SETUP}
    ${TEST_6_SETUP_VALUE} =    Get Variable Value    ${TEST_6_SETUP}
    IF    $TEST_SETUP_VALUE is not None
        Run Keyword    ${TEST_SETUP}
    END
    IF    $TEST_6_SETUP_VALUE is not None
        Run Keyword    ${TEST_6_SETUP}
    END

Test Teardown
    [Documentation]    test teardown
    ...                You can define the ${TEST_TEARDOWN} variable with a keyword for tearing down all your tests.
    ...                You can define the ${TEST_6_TEARDOWN} variable with a keyword for tearing down this specific test.
    ...                If both are defined, ${TEST_TEARDOWN} will be run after ${TEST_6_TEARDOWN}.

    ${TEST_6_TEARDOWN_VALUE} =    Get Variable Value    ${TEST_6_TEARDOWN}
    ${TEST_TEARDOWN_VALUE} =      Get Variable Value    ${TEST_TEARDOWN}
    IF    $TEST_6_TEARDOWN_VALUE is not None
        Run Keyword    ${TEST_6_TEARDOWN}
    END
    IF    $TEST_TEARDOWN_VALUE is not None
        Run Keyword    ${TEST_TEARDOWN}
    END

Retrieve Dataset
    [Documentation]    Retrieves Squash TM's datasets and stores them in a dictionary.
    ...
    ...                For instance, datasets containing 3 parameters "city", "country" and "currency"
    ...                have been defined in Squash TM.
    ...
    ...                First, this keyword retrieves parameter values from Squash TM
    ...                and stores them into variables, using the keyword 'Get Test Param':
    ...                ${city} =    Get Test Param    DS_city
    ...
    ...                Then, this keyword stores the parameters into the &{dataset} dictionary
    ...                with each parameter name as key, and each parameter value as value:
    ...                &{dataset} =    Create Dictionary    city=${city}    country=${country}    currency=${currency}

    ${start} =       Get Test Param    DS_start
    ${cuisine} =     Get Test Param    DS_cuisine
    ${a_la_fin} =    Get Test Param    DS_a_la_fin

    &{dataset} =    Create Dictionary    start=${start}    cuisine=${cuisine}    a_la_fin=${a_la_fin}

    RETURN    &{dataset}
