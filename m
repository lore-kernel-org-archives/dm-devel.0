Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577070;
	b=t/3fXOYzOsTH58jZ+zgVbTcYp2v0lHCHpSjUeOypdCvRqMF+u0aQFUajfodaFQmu087t
	 VC6FurzTXvKTdPTn1ZwiqJZ2ucSodNua508wLLePPt760+TCSnAqdggBfzqLVteN7wTv7
	 p6ZUcmNAC1R3hDHrpQo43IkR4P6Fqek0rd50jR0SQggQ6BmqbtAptZ4j5FHK304C/EzvA
	 Xj4slhEE+zDgOHqvLIFDwGh9x9IJLlj4lkkUbD2+KlZtSDgDp/+tqh0RIxgb1mfZ2Jd8X
	 fQYKOvuFO8jxRAZnaueSx1iitzgh63rNN1E8XeyZB54qYGn1zVlUFAPJ4kiztunI6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577070;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=s58aykPA7u0GiVJTZ3vLYtnSOTSr/FCKkUTq7AfqhLI=;
	b=YiGxTKYWfGulajwKEDkjLnbJxxWi5DgDNO5LwBcOcys931Bek72ZjfyJTC7ie7mppdHf
	 KpuI9gHzP+7tV81w0yO+DTihikjaCYAzMA2IAj/RXDBBQbuMuEaH7l6fmgbG+Z37eCaoY
	 6ZYAXoswstaCQHyrZJUhrvZfaZDb22cErzdi61VtVOX/b2EoecmQ5dEdDOiPBpJTxBWgY
	 oF9QEXWDglEAAviZ0mz/h4A++Mp5OpxcrTJapBgHtbRTCyEseuP7Cx5OF27Wh/fiFtTqg
	 4yknJVtGwn/GqGlxQcvN7DpJ/akES1x8QfRfFElCXgZz+xSGi4RxjYflMj1tCJwdAMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="Xd/h9woz";
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E22B606A687
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 06:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E22B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Xd/h9woz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=s58aykPA7u0GiVJTZ3vLYtnSOTSr/FCKkUTq7AfqhLI=;
	b=Xd/h9woz3PqJ2LuN8KfGAkQD6Ed5JZxQ/BQ6zgcEessQBdD8LETgSJFx7KmY16
	dvtFa183jcosgUY0MnEVCkSKeZuWPwHtMHUj9pKZKpJ0pr3WKD7rEEsQyE75iMFl
	Jf6GZF0v8sAwUiZdGzwezEdNJ+tqyjoPgN3YcHdUT7gVg=
From: Bilal Hashim <AeeSec@126.com>
To: Dongsheng Yang <dongsheng.yang@linux.dev>, Zheng Gu <cengku@gmail.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 [PATCH] dm-pcache: drain inflight writeback requests before freeing cache
Date: Fri, 18 Dec 2026 14:57:27 +0800
Message-ID: <179757704782.21560.11911078243335420161@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PSkvCgB3P+pP2SRrHZ7GEg--.23105S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr1rZw1rAw1UGr4fJFy3XFb_yoWrZF1kp3
	y3A34rJ3y8Zr1xJF98JFyxGF4rt3yDJa47Gay8ta1S9r1fuFyjgFyxKF1jvr1UJrZ3C3y3
	ur4qyry8ur1Igr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jw-BNUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrRlwC2sk2VkrCwAA3g

During teardown, dm_pcache_dtr() waits for upper DM requests
(pcache->inflight_reqs) to finish and then calls pcache_cache_stop()
before backing_dev_stop(). However, background writeback bios submitted
by cache_writeback_fn() are tracked only by backing_dev->inflight_reqs,
not pcache->inflight_reqs.

In pcache_cache_stop(), cache_writeback_exit() calls
cancel_delayed_work_sync(&cache->writeback_work) without waiting for
already-submitted writeback bios to complete, and cache_exit() then
frees cache->segments via kvfree(). When backing_dev_stop() subsequently
waits for backing_dev->inflight_reqs to drain, the completing writeback
bio invokes req_complete_fn() -> backing_dev_req_end() ->
writeback_end_req() -> writeback_ctx_end(), which dereferences the freed
cache->segments in cache_pos_advance() and cache_pos_encode() and
re-queues cache->writeback_work after it was cancelled.

Extract backing_dev_drain_reqs() from backing_dev_stop() and call it in
cache_writeback_exit() right after cancelling writeback_work, so all
in-flight writeback requests and their completion callbacks finish
before cache_exit() frees cache->segments. Also avoid re-queueing
cache->writeback_work in writeback_ctx_end() once pcache is stopping.

Tested in QEMU (x86_64, KASAN) using a 512 MiB pmem cache device and a
dm-delay backing device: removing the pcache target while a writeback
bio is in flight reproduces KASAN use-after-free reports in
cache_pos_advance() and cache_pos_encode() before this patch, and drains
cleanly with no KASAN or lockdep warnings after applying it.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/md/dm-pcache/backing_dev.c     | 10 +++++++---
 drivers/md/dm-pcache/backing_dev.h     |  1 +
 drivers/md/dm-pcache/cache_writeback.c |  4 +++-
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/md/dm-pcache/backing_dev.c b/drivers/md/dm-pcache/backing_dev.c
index 84b4e76..5c8421b 100644
--- a/drivers/md/dm-pcache/backing_dev.c
+++ b/drivers/md/dm-pcache/backing_dev.c
@@ -63,10 +63,8 @@ int backing_dev_start(struct dm_pcache *pcache)
 	return 0;
 }
 
-void backing_dev_stop(struct dm_pcache *pcache)
+void backing_dev_drain_reqs(struct pcache_backing_dev *backing_dev)
 {
-	struct pcache_backing_dev *backing_dev = &pcache->backing_dev;
-
 	/*
 	 * There should not be any new request coming, just wait
 	 * inflight requests done.
@@ -76,7 +74,13 @@ void backing_dev_stop(struct dm_pcache *pcache)
 
 	flush_work(&backing_dev->req_submit_work);
 	flush_work(&backing_dev->req_complete_work);
+}
+
+void backing_dev_stop(struct dm_pcache *pcache)
+{
+	struct pcache_backing_dev *backing_dev = &pcache->backing_dev;
 
+	backing_dev_drain_reqs(backing_dev);
 	backing_dev_exit(backing_dev);
 }
 
diff --git a/drivers/md/dm-pcache/backing_dev.h b/drivers/md/dm-pcache/backing_dev.h
index 8422e5e..7e054d7 100644
--- a/drivers/md/dm-pcache/backing_dev.h
+++ b/drivers/md/dm-pcache/backing_dev.h
@@ -62,6 +62,7 @@ struct pcache_backing_dev {
 
 struct dm_pcache;
 int backing_dev_start(struct dm_pcache *pcache);
+void backing_dev_drain_reqs(struct pcache_backing_dev *backing_dev);
 void backing_dev_stop(struct dm_pcache *pcache);
 
 struct pcache_backing_dev_req_opts {
diff --git a/drivers/md/dm-pcache/cache_writeback.c b/drivers/md/dm-pcache/cache_writeback.c
index e09560f..47ebc33 100644
--- a/drivers/md/dm-pcache/cache_writeback.c
+++ b/drivers/md/dm-pcache/cache_writeback.c
@@ -31,7 +31,8 @@ static void writeback_ctx_end(struct pcache_cache *cache, int ret)
 			mutex_unlock(&cache->dirty_tail_lock);
 		}
 	}
-	queue_delayed_work(cache_get_wq(cache), &cache->writeback_work, 0);
+	if (!pcache_is_stopping(CACHE_TO_PCACHE(cache)))
+		queue_delayed_work(cache_get_wq(cache), &cache->writeback_work, 0);
 }
 
 static void writeback_end_req(struct pcache_backing_dev_req *backing_req, int ret)
@@ -85,6 +86,7 @@ void cache_writeback_exit(struct pcache_cache *cache)
 	int ret;
 
 	cancel_delayed_work_sync(&cache->writeback_work);
+	backing_dev_drain_reqs(cache->backing_dev);
 
 	ret = backing_dev_flush(cache->backing_dev);
 	if (ret)
-- 
2.47.0

