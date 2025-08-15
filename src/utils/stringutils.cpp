#include "stringutils.h"

StringUtils::StringUtils(QObject *parent)
    : QObject{parent}
{

}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-26
     * @Creator          Nueck
     * @FuncPurpose      简化string
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString StringUtils::simplifyString(QString str){

    str.replace(QString("'"),QString(""));
    return str;
}
