Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328072;
	b=z878r+Vj5v5yG69VY8j/3CO/6ZKXCFJxeljSpEzIAzc9KYLmletuaVwFLf1IzyGzIN4r
	 lnDxEsbjvh9ktKEFX5j5O5polKUxVHfYQY7ZOFH2MHAY5n1DTpctbTUJJGMSK1/JYhrXF
	 +IBMDksB40NggdJORwIGMLkfbPkEfC+FUqblS9xDjiu3GG60pjE22/X7pRpJoF0Wb5YLl
	 EhJo/igS0H04jUfN9fYd5jKhXPZsbxCOZBm3gwdBC3zqyt5baLxAGnK1TM/FzTQiE1k6a
	 fspjTv6Cm/7HaIJ2eSnqXda7LXylsQeqZgcBEnbbNhmiu2j7xcuU3qHR+Vsihr0c1Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328072;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x+DiVKideNLYMtejRHhGClRbHctAhzUkm/l5QtXqlI8=;
	b=gArnxW+JxUFO1993Navhmo/g6VW5pfrrvNezCo2EP4x63lNf+7z5PtPSZXodAiaoytzo
	 iX1XGJU212jgKkTenh8vwlvquGBcJUKAk40DKJMxHiRiAnmyktUkgfk9VYxW+Ha6qPp1k
	 M4sV5nxTVXgPtcTd03jrnryI6IeWFCDS1XEUDeJ86CJH45HaOgTScOw/FBvKM+TNlTxNt
	 ptiPCPRgcswsuoYEIfwzJtCqZXoDnS2Z3ioUhFBAXz73Z7ZbsVF0T+yMjUe2pqHTk3CKn
	 yA6E9D7X8QXG6buuVsu6LJZE4/piU5UnwB8HCPiQzk/ZL4IBhoGzMn5Kw3VZw59HqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qFlJo15M;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF8760A2609
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 09:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF8760A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qFlJo15M
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797328069; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=x+DiVKideNLYMtejRHhGClRbHctAhzUkm/l5QtXqlI8=;
	b=qFlJo15MkO6QTe5dAIthCGGh7OU9NQMBJ0H/z2uXZMQ+dPgJh7wTm2IEdLPTPQuUUP42wY7OIeuOi9nOqKXCPMDap8JslZiuGBOdCV909WTsaFrdPOIMyEfZfxvldjbjwZhj2qoPcJClDydYfuIIf17ZLyGG0FbzVtHZpw7LU5s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHPZNPF_1797328068;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPZNPF_1797328068 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 17:47:48 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.6.y 17/17] md/raid5: clear bio status after waiting for reshape
Date: Tue, 15 Dec 2026 17:47:37 +0800
Message-Id: <20261215094737.97638-18-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <20261215094737.97638-17-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-7-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-8-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-9-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-10-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-11-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-12-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-14-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-15-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-16-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-17-yunye.zhao@linux.alibaba.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

[ Upstream commit 661102bb87e43b7e476f3a2ff34e916b800b5627 ]

Commit 41425f96d7aa ("dm-raid456, md/raid456: fix a deadlock for
dm-raid456 while io concurrent with reshape"), patch 12 of this series,
sets BLK_STS_RESOURCE on the md clone in the STRIPE_WAIT_RESHAPE path,
and md_end_clone_io() propagates it to the original bio. Neither the
md_handle_request() retry nor the block layer clears a stale bi_status
on a successful retry (req_bio_endio() only writes bi_status on error),
so a retried IO completes with BLK_STS_RESOURCE (-ENOMEM) even after
success.

Upstream clears this in commit 661102bb87e4 ("md/raid5: split reshape
bios before bitmap accounting"), which is an llbitmap feature rework
rather than a fix; its non-split path does 'front_bio->bi_status =
BLK_STS_OK; return false'. 6.6 has no bio split infrastructure, so take
only that status clearing: save front_bio before md_account_bio() and
clear front_bio->bi_status after wait_for_completion() in the
STRIPE_WAIT_RESHAPE path of raid5_make_request(). Without split,
front_bio is the original bio, matching the upstream non-split path.

Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/raid5.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 1bf829fd5709..5a91b5c93e82 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6193,6 +6193,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 	const int rw = bio_data_dir(bi);
 	enum stripe_result res;
 	int s, stripe_cnt;
+	struct bio *front_bio;
 
 	if (unlikely(bi->bi_opf & REQ_PREFLUSH)) {
 		int ret = log_handle_flush_request(conf, bi);
@@ -6252,6 +6253,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 			md_write_end(mddev);
 		return true;
 	}
+	front_bio = bi;
 	md_account_bio(mddev, &bi);
 
 	/*
@@ -6314,6 +6316,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 		bio_endio(bi);
 
 		wait_for_completion(&done);
+		front_bio->bi_status = BLK_STS_OK;
 		return false;
 	}
 
-- 
2.19.1.6.gb485710b

