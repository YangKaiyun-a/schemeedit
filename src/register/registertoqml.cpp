#include "registertoqml.h"

#include "data/db/blowingstirringtable.h"
#include "data/db/dataconnect.h"
#include "data/db/liquidmovetable.h"
#include "data/db/materialkbtable.h"
#include "data/db/nodetable.h"
#include "data/db/pcrconfigtable.h"
#include "data/db/shakerconfig.h"
#include "data/db/workflowtable.h"
#include "data/mqtt/mqttclient.h"
#include "logic/loginlogic.h"
#include "logic/mqttlogic.h"
#include "logic/paramdatalogic.h"
#include "logic/pcrlogic.h"
#include "logic/processlogic.h"
#include "logic/processtablelogic.h"
#include "logic/tablelogic.h"
#include "model/strategymodel.h"

RegisterToQml::RegisterToQml(QObject* parent) : QObject{parent}
{
    Backend();
    Model();
    DataTable();
    DataBase();
    CustomType();
    Struct();

    qDebug() << "--------RegisterToQml Init---------";
}

/**
 * @brief         析构函数
 * @author        Nueck
 * @date          2022-10-19
 */
RegisterToQml::~RegisterToQml() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-08
     * @Creator          Nueck
     * @FuncPurpose      后端包
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void RegisterToQml::Backend()
{
    // ProcessLogic注册到qml中
    qmlRegisterType<ProcessLogic>("Backend", 1, 0, "ProcessLogicObject");

    qmlRegisterType<ProcessTableLogic>("Backend", 1, 0, "ProcessTableLogicObject");

    qmlRegisterType<LoginLogic>("Backend", 1, 0, "LoginLogicObject");

    qmlRegisterType<PCRLogic>("Backend", 1, 0, "PCRLogicObject");

    qmlRegisterType<MqttLogic>("Backend", 1, 0, "MqttLogicObject");

    qmlRegisterType<ParamDataLogic>("Backend", 1, 0, "ParamDataLogicObject");

    qmlRegisterType<TableLogic>("Backend", 1, 0, "TableLogicObject");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-09
     * @Creator          Nueck
     * @FuncPurpose      数据库连接
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void RegisterToQml::DataBase()
{
    // 数据库连接
    qmlRegisterType<DataConnect>("DataBase", 1, 0, "DataConnectObject");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      model块
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void RegisterToQml::Model()
{
    qmlRegisterType<StrategyModel>("Model", 1, 0, "StrategyModel");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-05
     * @Creator          Nueck
     * @FuncPurpose      自定义的类型
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void RegisterToQml::CustomType()
{
    qmlRegisterType<MqttClient>("CustomType", 1, 0, "MqttClient");
}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-06
     * @Creator          Nueck
     * @FuncPurpose      自定义的结构体
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void RegisterToQml::Struct()
{
    qmlRegisterType<GatherMessageStruct>("Struct", 1, 0, "GatherMessageStruct");

    qmlRegisterType<MaterialKBStruct>("DataTable", 1, 0, "MaterialKBStruct");

    qmlRegisterType<LiquidMoveStruct>("DataTable", 1, 0, "LiquidMoveStruct");

    qmlRegisterType<BlowingStirringStruct>("DataTable", 1, 0, "BlowingStirringStruct");

    qmlRegisterType<PcrConfigStruct>("DataTable", 1, 0, "PcrConfigStruct");

    qmlRegisterType<ShakerConfigStruct>("DataTable", 1, 0, "ShakerConfigStruct");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      数据库的一些常量和枚举
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void RegisterToQml::DataTable()
{
    qmlRegisterType<WorkFlowTable>("DataTable", 1, 0, "WorkFlowTable");
    qmlRegisterType<ShakerConfig>("DataTable", 1, 0, "ShakerConfigTable");
    qmlRegisterType<PcrConfigTable>("DataTable", 1, 0, "PcrConfigTable");
    qmlRegisterType<LiquidMoveTable>("DataTable", 1, 0, "LiquidMoveTable");
    qmlRegisterType<BlowingStirringTable>("DataTable", 1, 0, "BlowingStirringTable");
    qmlRegisterType<NodeTable>("DataTable", 1, 0, "NodeTable");
}
