#include "paramdatalogic.h"

#include "data/Constant.h"
#include "data/db/blowingstirringtable.h"
#include "data/db/liquidmovetable.h"
#include "data/db/magnenticbartable.h"
#include "data/db/materialkbtable.h"
#include "data/db/materialtable.h"
#include "data/db/nodetable.h"
#include "data/db/pcrconfigtable.h"
#include "data/db/processtable.h"
#include "data/db/shakerconfig.h"
#include "data/db/storagetable.h"
#include "data/db/tabledata.h"
#include "data/db/workflowtable.h"
#include "utils/generalutils.h"

ParamDataLogic::ParamDataLogic(QObject *parent) : QObject{parent}
{
    if (!QFile::exists(GlobConstant::Get().processDataFile))
    {
        QFile file(GlobConstant::Get().processDataFile);

        if (Q_UNLIKELY(!file.open(QIODevice::ReadOnly | QIODevice::Append) || !file.exists()))
        {
            qWarning() << "--------流程数据文件创建失败--------";
            return;
        }

        file.close();
    }
}

QVariantList ParamDataLogic::getProcessData(DataTypeEnum type, const QString arg) const
{
    QVariantList m_list;
    // 判断数据是否写入成功
    if (!writeFileStatus) return m_list;
    // 打开文件
    QFile file(GlobConstant::Get().processDataFile);

    // QIODevice::Truncate实现覆盖
    if (Q_UNLIKELY(!file.open(QIODevice::ReadOnly)))
    {
        qWarning() << "流程数据文件打开失败";
        return m_list;
    }

    // 读取文件
    QByteArray byte = file.readAll();
    file.close();

    QJsonObject obj = QJsonDocument::fromJson(byte).object();

    QJsonObject arr;

    QJsonArray array;

    switch (type)
    {
    case DataTypeEnum::storage:
        return obj.value("storage").toArray().toVariantList();
        break;
    case DataTypeEnum::material:
        array = obj.value("material").toArray();
        foreach (const QJsonValue m_value, array)
        {
            if (m_value.toObject().value("type").toString() == arg)
            {
                m_list.append(m_value.toObject());
            }
        }
        return m_list;
        break;
    case DataTypeEnum::blowStrategy:
        arr = obj.value("strategy").toObject();
        return arr.value("blow").toArray().toVariantList();

        break;
    case DataTypeEnum::imbibingStrategy:
        arr = obj.value("strategy").toObject();
        return arr.value("imbibing").toArray().toVariantList();

        break;
    case DataTypeEnum::sprayStrategy:
        arr = obj.value("strategy").toObject();
        return arr.value("spray").toArray().toVariantList();

        break;
    case DataTypeEnum::shakerStrategy:
        arr = obj.value("strategy").toObject();
        return arr.value("shaker").toArray().toVariantList();
        break;
    case DataTypeEnum::pcrScheme:
        return obj.value("pcrScheme").toArray().toVariantList();
        break;
    case DataTypeEnum::tableData:
        return obj.value("table").toArray().toVariantList();
        break;

    case DataTypeEnum::magnenticStrategy:
        arr = obj.value("strategy").toObject();
        return arr.value("magnentic").toArray().toVariantList();

    case DataTypeEnum::globalTableData:
        return obj.value("globalTable").toArray().toVariantList();
        break;

    case DataTypeEnum::materialKB:
        arr = obj.value("strategy").toObject();
        return arr.value("materialKB").toArray().toVariantList();
        break;

    default:
        return QVariantList();
        break;
    }

    return {};
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-11
     * @Creator          Nueck
     * @FuncPurpose      将数据保存在json中
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void ParamDataLogic::updateDataToJson()
{
    // 目前暂时默认把所有数据存起来之后有有选择把选择的放进数据文件中
    QJsonObject obj;

    NodeTable N;
    StorageTable S;
    MaterialTable M;
    MaterialKBTable m;
    LiquidMoveTable L;
    WorkFlowTable W;
    BlowingStirringTable B;
    ShakerConfig Shaker;
    PcrConfigTable P;
    ProcessTable table;
    MagnenticBarTable magnentic;
    TableData T;

    // 获取数据
    QJsonArray storageArr = S.getAllStorageArray();
    QJsonArray materialArray = M.getAllMaterialArray();
    QJsonArray pcrArr = P.getAllPcrConfigArray();
    QJsonArray sprayArr = L.getSprayStrategyList();
    QJsonArray ImbibingArr = L.getImbibingStrategyList();
    QJsonArray blowArr = B.getBlowingStirringList();
    QJsonArray shakerArr = Shaker.getShakerConfigList();
    QJsonArray tableArr = table.getAllProcessTableArray();
    QJsonArray magnenticArr = magnentic.getAllMagnenticBarArray();
    QJsonArray globalTableArr = T.getAllTableDataArray();
    QJsonArray materialKBArr = m.getMaterialKBList();

    // 生成json
    obj.insert("storage", storageArr);
    obj.insert("material", materialArray);
    obj.insert("pcrScheme", pcrArr);
    obj.insert("table", tableArr);
    obj.insert("globalTable", globalTableArr);

    QJsonObject m_obj;
    m_obj["spray"] = sprayArr;
    m_obj["imbibing"] = ImbibingArr;
    m_obj["blow"] = blowArr;
    m_obj["shaker"] = shakerArr;
    m_obj["magnentic"] = magnenticArr;
    m_obj["materialKB"] = materialKBArr;

    obj.insert("strategy", m_obj);

    // 打开文件
    QFile file(GlobConstant::Get().processDataFile);

    // QIODevice::Truncate实现覆盖
    if (Q_UNLIKELY(!file.open(QIODevice::WriteOnly | QIODevice::Truncate)))
    {
        qWarning() << "流程数据文件打开失败";
        setWriteFileStatus(false);
    }

    // 使用QtextStream 确定写入文本的字符集
    QTextStream streamFileOut(&file);

    // 将文件读到流中
    streamFileOut << GeneralUtils::fromObjToString(obj);

    streamFileOut.flush();

    file.close();

    setWriteFileStatus(true);
}

bool ParamDataLogic::getWriteFileStatus() const
{
    return writeFileStatus;
}

void ParamDataLogic::setWriteFileStatus(bool newWriteFileStatus)
{
    if (writeFileStatus == newWriteFileStatus)
        return;

    writeFileStatus = newWriteFileStatus;
    emit writeFileStatusChanged();
}
