#ifndef STRINGUTILS_H
#define STRINGUTILS_H

#include <QObject>


//对字符的一下简单处理类
class StringUtils : public QObject
{
    Q_OBJECT
public:
    explicit StringUtils(QObject *parent = nullptr);

signals:

public:

    static QString simplifyString(QString string);

};

#endif // STRINGUTILS_H
