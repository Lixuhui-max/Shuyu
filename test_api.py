import urllib.request
import json

# 测试不同类别的书籍评论
books_to_test = [
    ('lit-001', '文学小说'),
    ('cs-001', '计算机编程'),
    ('psy-001', '心理学'),
    ('sci-001', '科普科幻'),
    ('kid-001', '少儿绘本')
]

for book_code, category in books_to_test:
    url = f'http://localhost:8080/api/books/{book_code}'
    try:
        with urllib.request.urlopen(url) as response:
            data = json.loads(response.read())
            reviews = data['data']['reviewList']
            print(f'\n=== {category} ({book_code}) ===')
            print(f'评论数量: {len(reviews)}')
            if reviews:
                print('--- 部分评论 ---')
                for rev in reviews[:3]:
                    print(f"点赞数: {rev['likeCount']}")
                    print(f"评论: {rev['content']}")
                    print('---')
    except Exception as e:
        print(f'Error fetching {book_code}: {e}')