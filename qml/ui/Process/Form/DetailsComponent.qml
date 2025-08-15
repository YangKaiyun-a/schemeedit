import QtQuick
import "../Form"

ProcessDetails {

    //    property var nowRowData: {
    //        "id": 0,
    //        "e_name": "",
    //        "name": "",
    //        "flux": "1",
    //        "desc": "",
    //        "create_time": "",
    //        "modify_time": "",
    //        "modelData": []
    //    }
    _name: processTableLogic.nowRowData["name"]
    _flux: processTableLogic.nowRowData["flux"]
    _createTime: processTableLogic.nowRowData["create_time"]
    _modificationTime: processTableLogic.nowRowData["modify_time"]
    _desc: processTableLogic.nowRowData["desc"]
}
