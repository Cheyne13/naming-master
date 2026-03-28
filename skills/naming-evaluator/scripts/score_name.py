#!/usr/bin/env python3
"""
命名评分计算器
输入各维度分数，计算加权总分和排名。
"""

import json
import sys

# 默认权重配置
DEFAULT_WEIGHTS = {
    "认知": 0.25,
    "语言": 0.25,
    "文化": 0.20,
    "法律": 0.15,
    "商业": 0.15
}

def calculate_score(scores: dict, weights: dict = None) -> dict:
    """
    计算单个候选名的加权总分。

    Args:
        scores: {"认知": 4.2, "语言": 3.8, "文化": 4.0, "法律": 3.5, "商业": 4.0}
        weights: 自定义权重，不传则用默认

    Returns:
        {"总分": 3.95, "各维度": {...}, "星级": "⭐⭐⭐⭐"}
    """
    w = weights or DEFAULT_WEIGHTS

    total = sum(scores.get(dim, 3.0) * w.get(dim, 0) for dim in w)

    # 星级映射
    if total >= 4.5:
        stars = "⭐⭐⭐⭐⭐"
    elif total >= 4.0:
        stars = "⭐⭐⭐⭐"
    elif total >= 3.5:
        stars = "⭐⭐⭐"
    elif total >= 3.0:
        stars = "⭐⭐"
    else:
        stars = "⭐"

    return {
        "总分": round(total, 2),
        "各维度": scores,
        "星级": stars,
        "权重": w
    }


def rank_candidates(candidates: list, weights: dict = None) -> list:
    """
    对多个候选名排名。

    Args:
        candidates: [{"名字": "xxx", "分数": {"认知": 4, ...}}, ...]
        weights: 自定义权重

    Returns:
        排序后的候选名列表，附排名和总分
    """
    results = []
    for c in candidates:
        result = calculate_score(c["分数"], weights)
        result["名字"] = c["名字"]
        results.append(result)

    results.sort(key=lambda x: x["总分"], reverse=True)

    for i, r in enumerate(results):
        r["排名"] = i + 1

    return results


def print_ranking_table(results: list):
    """打印排名表"""
    print("\n## 候选名评分排名\n")
    print("| 排名 | 名字 | 总分 | 认知 | 语言 | 文化 | 法律 | 商业 | 推荐度 |")
    print("|------|------|------|------|------|------|------|------|--------|")

    for r in results:
        scores = r["各维度"]
        print(f"| {r['排名']} | {r['名字']} | {r['总分']} | "
              f"{scores.get('认知', '-')} | {scores.get('语言', '-')} | "
              f"{scores.get('文化', '-')} | {scores.get('法律', '-')} | "
              f"{scores.get('商业', '-')} | {r['星级']} |")


if __name__ == "__main__":
    # 示例用法：从命令行传入JSON
    if len(sys.argv) > 1:
        data = json.loads(sys.argv[1])
        if isinstance(data, list):
            results = rank_candidates(data)
            print_ranking_table(results)
        elif isinstance(data, dict) and "分数" in data:
            result = calculate_score(data["分数"])
            print(json.dumps(result, ensure_ascii=False, indent=2))
    else:
        # 演示模式
        demo_candidates = [
            {"名字": "云鲸", "分数": {"认知": 4.2, "语言": 4.5, "文化": 4.0, "法律": 3.5, "商业": 4.0}},
            {"名字": "石头", "分数": {"认知": 4.8, "语言": 3.5, "文化": 3.0, "法律": 2.0, "商业": 3.5}},
            {"名字": "追觅", "分数": {"认知": 3.5, "语言": 4.0, "文化": 3.5, "法律": 4.0, "商业": 4.0}},
        ]
        results = rank_candidates(demo_candidates)
        print_ranking_table(results)
        print(f"\n完整数据：")
        print(json.dumps(results, ensure_ascii=False, indent=2))
