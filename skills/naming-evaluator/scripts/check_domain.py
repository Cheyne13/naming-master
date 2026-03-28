#!/usr/bin/env python3
"""
域名可用性批量检查（降级方案）
当 GoDaddy MCP 不可用时使用此脚本。
通过 DNS 查询和 WHOIS 简单检查域名是否已被注册。
"""

import subprocess
import json
import sys


def check_domain_dns(domain: str) -> dict:
    """
    通过 DNS 查询检查域名是否已注册。
    这是一个简单的启发式检查——如果 DNS 有记录，域名大概率已被注册。

    Returns:
        {"domain": "xxx.com", "likely_registered": True/False, "method": "dns"}
    """
    try:
        result = subprocess.run(
            ["nslookup", domain],
            capture_output=True, text=True, timeout=5
        )
        # 如果返回了IP地址，说明域名已注册并解析
        if "Address" in result.stdout and "NXDOMAIN" not in result.stdout:
            return {"domain": domain, "likely_registered": True, "method": "dns"}
        else:
            return {"domain": domain, "likely_registered": False, "method": "dns"}
    except (subprocess.TimeoutExpired, FileNotFoundError):
        return {"domain": domain, "likely_registered": None, "method": "dns", "error": "检查失败"}


def batch_check(name: str, tlds: list = None) -> list:
    """
    批量检查一个品牌名在多个后缀下的域名可用性。

    Args:
        name: 品牌名（拼音或英文）
        tlds: 要检查的后缀列表，默认 [".com", ".cn", ".com.cn", ".net", ".co"]
    """
    if tlds is None:
        tlds = [".com", ".cn", ".com.cn", ".net", ".co"]

    results = []
    for tld in tlds:
        domain = f"{name}{tld}"
        result = check_domain_dns(domain)
        results.append(result)

    return results


def print_results(name: str, results: list):
    """打印检查结果表格"""
    print(f"\n## 域名可用性检查：{name}\n")
    print("| 域名 | 状态 | 说明 |")
    print("|------|------|------|")

    for r in results:
        if r.get("error"):
            status = "⚠️ 未知"
            note = "检查失败，请手动验证"
        elif r["likely_registered"]:
            status = "❌ 已注册"
            note = "该域名已被注册"
        else:
            status = "✅ 可能可用"
            note = "DNS无记录，可能可注册（需进一步确认）"

        print(f"| {r['domain']} | {status} | {note} |")

    print("\n> 注意：DNS检查仅为初步判断。域名可能已注册但未设置DNS解析。建议使用域名注册商官网进行最终确认。")


if __name__ == "__main__":
    if len(sys.argv) > 1:
        name = sys.argv[1]
        tlds = sys.argv[2].split(",") if len(sys.argv) > 2 else None
        results = batch_check(name, tlds)
        print_results(name, results)
    else:
        # 演示模式
        print("用法: python check_domain.py <品牌名拼音> [.com,.cn,.net]")
        print("\n演示：")
        results = batch_check("yunqing")
        print_results("yunqing", results)
