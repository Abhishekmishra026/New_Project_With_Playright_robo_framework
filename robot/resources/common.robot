*** Settings ***
Documentation    Shared Robot settings, variables, and keywords

Resource         page_objects/browser.robot
Resource         page_objects/login.robot
Resource         page_objects/search.robot
Resource         page_objects/cart.robot
Resource         page_objects/wishlist.robot
Resource         suite_setup.robot

Variables        ${CURDIR}/data/variables.py
Variables        ${CURDIR}/data/test_data.robot

Library          SeleniumLibrary
Library          OperatingSystem
Library          Collections