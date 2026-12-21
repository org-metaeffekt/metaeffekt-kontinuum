# Convert - SPDX to Inventory

Used to convert an SPDX 2.x document in JSON, XML or YAML format into an inventory. Tag-value and RDF documents are not
supported.

## Properties

The different properties are sorted into three different groups which are explained in the top level [README](../../README.md)
of this repository.

### Input / Output
| Parameter             | Required | Description                                                                      |
|-----------------------|----------|----------------------------------------------------------------------------------|
| input.bom.file        | yes      | The SPDX document which to convert to an inventory.                              |
| output.inventory.file | yes      | The file path of the output inventory.                                           |


### Parameters
| Parameter                      | Required | Description                                                                                                         |
|--------------------------------|----------|---------------------------------------------------------------------------------------------------------------------|
| param.include.licenses.enabled | no       | If set to true, the declared license of each package is included unchanged as the component specified license.      |

### Environment
None
