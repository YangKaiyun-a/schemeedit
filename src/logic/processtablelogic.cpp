#include "processtablelogic.h"

#include "processlogic.h"
#include "utils/generalutils.h"

ProcessTableLogic::ProcessTableLogic(QObject* parent) : TableHandle(parent),
    W(new WorkFlowTable)
{
    connect(this, &ProcessTableLogic::numChanged, this, &ProcessTableLogic::dataSolt);
    connect(this, &ProcessTableLogic::pageChanged, this, &ProcessTableLogic::dataSolt);
    connect(this, &ProcessTableLogic::queryStrChanged, this, &ProcessTableLogic::dataSolt);
}

ProcessTableLogic::~ProcessTableLogic()
{

}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-29
     * @Creator          Nueck
     * @FuncPurpose      数据变化改变list参数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void ProcessTableLogic::dataSolt()
{
    if (page == -1 || num == -1)
        return;

    // 数据发生改变的时候
    setProcessTableMap(getProcessTableLists());
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-18
     * @Creator          Nueck
     * @FuncPurpose      获取可分页的数量
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
int ProcessTableLogic::getPageNum(int num)
{
    int length = W->getCount();
    int pages = qCeil(length / num);

    return pages;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-16
     * @Creator          Nueck
     * @FuncPurpose      获取文件的信息给qml(在使用前需要获取num)
     * @InputParam       页数，一页多少
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessTableLogic::getProcessTableLists()
{
    QVariantList m_list;

    m_list = W->getWorkFlowTableList(page, num, queryStr);

    QVariantMap m_map;

    m_map["page"] = getPageNum(num);  // 可显示的页数
    m_map["num"] = num;
    m_map["total"] = W->getCount();
    m_map["model"] = m_list;

    return m_map;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-16
     * @Creator          Nueck
     * @FuncPurpose      获取对应index的文本json显示给流程样式
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessTableLogic::getProcessTable(QString e_name)
{
    // 获取UI数据
    QString data = W->getWorkFlowUIJson(e_name);

    QJsonDocument m_doc = GeneralUtils::fromStringToJson(data);

    if (!m_doc.isObject()) return QVariantMap();

    QJsonObject m_obj = m_doc.object();

    QJsonObject obj;

    // ui数据
    obj.insert("modelData", m_obj.value("modelData").toArray());
    // 手动输入
    obj.insert("manualInputList", m_obj.value("manualInputList").toArray());

    return obj.toVariantMap();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-16
     * @Creator          Nueck
     * @FuncPurpose      导入文件
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessTableLogic::importFile(QUrl path) {
    // 设置后缀名称
    QString suffix = path.path().right(3);
    QString json = path.path().right(4);

    if (suffix != "sch" && json != "json") {
        return returnInfo(false, "导入文件类型错误");
    }

#if defined(Q_OS_WIN32)

    QString m_t = path.path().right(path.path().length() - 1);

    QFile file(m_t);
#else
    QFile file(path.path());

#endif

    // 判断内部数据是否一致
    if (file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        QString data = file.readAll();

        // 将文件内容转变成json
        QJsonDocument m_doc = GeneralUtils::fromStringToJson(data);

        if (m_doc.isObject()) {
            QJsonObject m_innerObj = m_doc.object();

            // 暂时不支持json的导入
            // TODO:支持json的导入
            if (json == "json") {
                if (m_innerObj.value("config").isNull()) {
                    return returnInfo(false, "导入失败,Json数据格式错误");
                }
            }

            if (suffix == "sch") {
                QString name = m_innerObj.value("name").toString();
                if (judgeNameSame(name)) {
                    // 如果存在相同文件返回false
                    return returnInfo(false, "导入失败,方案名称重复");
                } else {
                    // 读文件保存
                    QVariantMap map = m_innerObj.toVariantMap();
                    isImport = true;
                    if (add(map).value("status").toBool()) {
                        isImport = false;
                        return returnInfo(true, "导入成功");
                    } else {
                        isImport = false;
                        return returnInfo(true, "导入失败");
                    }
                }
            }
        }
    }
    isImport = false;
    return returnInfo(false, "导入失败");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-17
     * @Creator          Nueck
     * @FuncPurpose      导出文件
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QVariantMap ProcessTableLogic::exportFile(const QString e_name,
                                          QVariantMap nowRowData, QUrl path) {
    // 获取要保存的位置信息
#if defined(Q_OS_WIN32)

    QString m_t = path.path().right(path.path().length() - 1);

    QFile file(m_t);
#else
    QFile file(path.path());

#endif

    // 覆盖原来的内容
    // QIODevice::Truncate实现覆盖
    if (Q_UNLIKELY(!file.open(QIODevice::WriteOnly | QIODevice::Truncate))) {
        return returnInfo(true, "导出失败");
        qWarning() << "默认文件打开失败";
    }

    // 使用QtextStream 确定写入文本的字符集
    QTextStream streamFileOut(&file);

    streamFileOut.setEncoding(QStringConverter::Utf8);

    // 将文件读到流中
    streamFileOut << converToFileJson(e_name, nowRowData);

    streamFileOut.flush();

    file.close();

    return returnInfo(true, "导出成功");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-30
     * @Creator          Nueck
     * @FuncPurpose      摘要
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString ProcessTableLogic::converToFileJson(QString e_name,
                                            QVariantMap nowRowData) {
    // 获取UI数据
    QString str = W->getWorkFlowUIJson(e_name);

    QJsonDocument m_doc = GeneralUtils::fromStringToJson(str);

    QJsonArray m_array;
    if (m_doc.isObject()) {
        QJsonObject m_obj = m_doc.object();
        QJsonValue m_value = m_obj.value("modelData");
        if (m_value.isArray()) {
            m_array = m_value.toArray();
        }
    }
    QJsonObject obj;

    obj = GeneralUtils::fromVariantMap(nowRowData);

    // 置空英文名称
    obj["e_name"] = e_name;

    obj["modelData"] = m_array;

    return GeneralUtils::fromObjToString(obj);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-17
     * @Creator          Nueck
     * @FuncPurpose      删除文件
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessTableLogic::remove(QString e_name) {
    if (W->deleteParamData(e_name)) {
        dataSolt();
        return returnInfo(true, "删除成功");
    }
    return returnInfo(false, "删除失败");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-16
     * @Creator          Nueck
     * @FuncPurpose      将数据保存在(这是更新数据)
     * @InputParam
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessTableLogic::update(QString e_name, QVariantMap map) {
    QVariantMap m_map = processingParameter(map, ProcessingParamEnum::Update);
    if (W->updateParamData(e_name, m_map)) {
        // 更新数据
        dataSolt();
        return returnInfo(true, "保存成功");
    }
    return returnInfo(false, "保存失败");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-17
     * @Creator          Nueck
     * @FuncPurpose      添加文件
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessTableLogic::add(QVariantMap map) {
    QVariantMap m_map = processingParameter(map, ProcessingParamEnum::Add);

    if (W->insertParamData(m_map)) {
        // 更新数据
        dataSolt();
        return returnInfo(true, "添加成功");
    }
    return returnInfo(false, "添加失败");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-02-07
     * @Creator          Nueck
     * @FuncPurpose      处理参数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QVariantMap ProcessTableLogic::processingParameter(QVariantMap map,
                                                   ProcessingParamEnum type) {
    QVariantMap m_map;
    QJsonObject obj;

    foreach (const QString& key, map.keys()) {
        switch (type) {
        case ProcessingParamEnum::Add:

            if (key == "e_name")
                m_map[W->workFlowStruct.sub_name] = W->getRandomEName();

            if (key == "create_time") {
                if (isImport) {
                    m_map[W->workFlowStruct.create_time] =
                        map.value("create_time").toString();
                    ;
                } else {
                    m_map[W->workFlowStruct.create_time] =
                        GeneralUtils::getCurrentDataString();
                }
            }

            break;
        case ProcessingParamEnum::Update:
            if (key == "create_time" || key == "e_name") continue;
            break;
        }

        if (key == "name")
            m_map[W->workFlowStruct.sub_c_name] = map.value("name").toString();

        if (key == "flux")
            m_map[W->workFlowStruct.flux] = map.value("flux").toInt();

        if (key == "desc")
            m_map[W->workFlowStruct.description] = map.value("desc").toString();

        if (key == "modify_time")
            m_map[W->workFlowStruct.modify_time] =
                GeneralUtils::getCurrentDataString();

        if (key == "is_child_node") {
            m_map[W->workFlowStruct.is_child_node] =
                map.value("is_child_node").toBool();
        }

        if (key == "modelData") {
            QJsonArray m_array;
            QJsonValue value = map.value("modelData").toJsonValue();
            if (value.isArray()) {
                m_array = value.toArray();
            }
            // 解析ui数据变成json
            ProcessLogic p;
            QVariantMap map = p.parsingProcessListToJson(m_array.toVariantList());
            m_map[W->workFlowStruct.sub_config] = GeneralUtils::fromMapToString(map);

            obj.insert("modelData", m_array);
        }

        // 如果包含手动输入
        if (key == "manualInputList") {
            QJsonArray m_array;
            QJsonValue value = map.value("manualInputList").toJsonValue();
            if (value.isArray()) {
                m_array = value.toArray();
            }
            obj.insert("manualInputList", m_array);
        }
    }

    // 存放UI数据
    if (!obj.isEmpty())
        m_map[W->workFlowStruct.sub_ui] = GeneralUtils::fromObjToString(obj);

    return m_map;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-17
     * @Creator          Nueck
     * @FuncPurpose      判断方案名称是否存在
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool ProcessTableLogic::judgeNameSame(QString name) {
    return W->cNameExistStatus(name);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-01
     * @Creator          Nueck
     * @FuncPurpose      返回信息
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessTableLogic::returnInfo(bool status, const QString info) {
    QVariantMap m_map;

    m_map["status"] = status;
    m_map["desc"] = info;

    return m_map;
}

QString ProcessTableLogic::getQueryStr() const { return queryStr; }

void ProcessTableLogic::setQueryStr(const QString& newQueryStr) {
    if (queryStr == newQueryStr) return;
    queryStr = newQueryStr;
    emit queryStrChanged();
}
QVariantMap ProcessTableLogic::getProcessTableMap() { return processTableMap; };

void ProcessTableLogic::setProcessTableMap(
    const QVariantMap& newProcessTableMap) {
    if (processTableMap == newProcessTableMap) return;
    processTableMap = newProcessTableMap;
    emit processTableMapChanged();
}

int ProcessTableLogic::getPage() const { return page; }

void ProcessTableLogic::setPage(int newPage) {
    if (page == newPage) return;
    page = newPage;
    emit pageChanged();
}

int ProcessTableLogic::getNum() const { return num; }

void ProcessTableLogic::setNum(int newNum) {
    if (num == newNum) return;
    num = newNum;
    emit numChanged();
}
