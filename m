Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183742;
	b=RlBeE7I84GSV9Z7NcedqpFXos4denYDtAFiVEcAyOKMRDlI0hmbGLoRFzzF4OOMSFt8B
	 g8Ayf82KuzFHKsREtXuThkuPDsOplTE14AvNKWHslfbvQKNIs+XtOK6gO/Js4w+lJOXAJ
	 taG6JU7Ioqppg9kh2Oh4kZLn6bj9KgJ3bZJFtf5np3N10s1GuYGq7ZaAdeVlyoTF6v+Fu
	 9HR9IagTojbKN7X3nY6PeumsUa2jHnBu7HNGSP5nK0UoGusyyhjG/GYUc7LIdYfj2HaVj
	 ufoTL5jdgC+FDoedaTaU0UFWiOuXWBHX5vZ3ml+UIqsy2O3MzS7m3V5ryvsowMCYKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oYg4jyB0MS/19l2QUc9rWOXxYE+6xr+XRc6cCENAR0g=;
	b=AguO/iS3WRpdw73pmb8BERYCuUkuRch8c5wXHeoVTjxI9L8DhLCwl2nP88lA1nOyUzUF
	 NdrQvplUO8zVtZMopgiT+jaaj6Wzci5p2QQ+529DFtMfnD14BEeGMgUEKlKqK1FDf1hE1
	 QdyFU4FOyZJPCpDb64OpM89Z+xotkxQIcHW/qEcJzbqpIgX5lhHyBupaM2wvdqnSUp1Oy
	 jfoqma6QHrmMCqDwQrCuLmeM2LbQFCZQ9E+q+mMpIlgRbjhTAYuwK4V7suO08hiWjR4h7
	 ppNV8mAd1s53yIF6StVG8VNI8NwQ5BkkSw8r76ZI9baYeZzLC8zvSw0WZ2dQeDYqJ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRHDaRPe;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0AA606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 07:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRHDaRPe
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1946785b3a.1
        for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 23:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183741; x=1798788541; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYg4jyB0MS/19l2QUc9rWOXxYE+6xr+XRc6cCENAR0g=;
        b=sRHDaRPenNHKVl/2AuZ8Ry1HnM0wh0clqvH9fTj1ecYDgs14bL4ddixZ0PfJ1YcrAJ
         doPmo15y7wtpWR0O03az5D25qc/v7sk+D6pf7XVcWQebbdPYPiz4YBcDM0j90emYOi2j
         2hOrnlAMFv8GFLxe6I4zVgT0dCscnKUnk5VVTaEAMflvtcrn5EkJApRJpiNu0BFeq0JX
         Gw+flgQr0XRaVgbCOCgZnlhT2HMy1J8V5+TEJ2L2FVP6BrKcA+7YTQsuVP/uhtOMh46x
         /jZ1xCbdrR689f+Q1119q+j5PTkChdDRHmVL91KuYfvz98acORkvBEiENWBaLYQbLS9k
         872Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183741; x=1798788541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYg4jyB0MS/19l2QUc9rWOXxYE+6xr+XRc6cCENAR0g=;
        b=tYRZ6IMqcsMGY6GbBX8GXn0tulZY2gaCFZnHIeoRDq5s6782EP6XaWPiqYoU4lnJQN
         uBsT5U6csJQqI3X4TeShbT4Jw2Ykz/Jn0scdUVmjnncUvTKRLQI+tUPFhOHO5IeOmlj2
         x3qoWQEhGhaZyUpQVYOSl1ZzJ3c+/rZhoG96uCc7y1/CpDaNV7FocyK41tuHVXU5LR4d
         CYJnL9KzdcdDy5dIb7e0IEPawZ1j8MEpc+ejo+89vjRKTrY75G7QqRf68BypReVykVoV
         T4TTuOx8Ru9BXRKtK+MuGvOxMpYbB60fM4LAVcO7SaFPDrtMy12dM9yk3iH8NGBzFxfA
         PLOw==
X-Gm-Message-State: AB4q+uGBhjJ6TKKYs8BaC+NR7Q9ZhQPsfaa7oIPHMrL7KuSEgGUC5JTA
	yevM078qb+yw447gavHTl0RawPzn1h0Yzpia5RQREloXHl2Ys3LuXyd5
X-Gm-Gg: AZFdTZe/7DoPjAwqwQAmXyQ1nn3lCaSItU5dxCW0KtVEImxtp6zWl139Oz0Xk/iFb9+
	KQ0Z5GeStADkGvVSQwONVGIHVmdwvc4HV+EpwhqAF/G8MWH8Phvyyuu+G5slTCtvDVUXyFPl6xF
	zbbSuCkrnN67mOFmWUZ6Aql6lCRsADEnr2yU6bXwT9RjkJx17EAcwQA3TntLfYWQkqmKnuZpor6
	mBsk1389mg536FNJS6Azm4XguDnCkwTDaikpTj0ued8PlFbnFhcvoXXILv2fEY78Ix35xT8o8cq
	8vLTQp1TZlQhXyoCE5HQNJW7HIOVIl0TGdzHAnoL//YH3gxNYKpESEjr8VXSXFnOkjbVReArLUJ
	M7B549EvlXTsi876yKOG16mB3pVX69wWrsCkaShHqfDtnAtPx29PaeyX8+M20PfnYOZ7q3nyN+j
	Nr393cBg5AVUu0TYzRUofgbYVYCv3l7gZ+lfE7RwyueKQ9Uw5tG85O/V8iZfKz4y6n42StP36bG
	xPoRXPcuWHp4kYEayfOdkKS0sTk58MyTQbi/q2zG96nu+6j87Ns9C5iBU2zSgCBHfvpOO0fFtbK
	rZQ/Sc7oi56PTLdPUkBsjz15Ja7msLHm34afda8RN2GCO8kmt8iEUvenYQr2G2pS7x2S3YgDY3L
	qElmJRXU=
X-Received: by 2002:a17:90a:ec84:b0:3bc:348:4c98 with SMTP id 98e67ed59e1d1-3bc03484e52mr4956611a91.55.1798183740744;
        Thu, 24 Dec 2026 23:29:00 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm30365816a91.12.2026.12.24.23.28.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:29:00 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com
Cc: dm-devel@lists.linux.dev
Subject: [PATCH] dm cache: Fix refcount race when closing metadata
Date: Fri, 25 Dec 2026 15:28:56 +0800
Message-ID: <20261225072856.34731-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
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

dm_cache_metadata_close() decrements cmd->ref_count with
refcount_dec_and_test() before taking table_lock. The object remains on
the global table until the lock is acquired, so a concurrent lookup() can
find it, increment a zero refcount, and return an object that the closing
thread is about to free. The new cache target then accesses freed
metadata.

Use refcount_dec_and_mutex_lock() so that the transition to zero happens
while table_lock is held, serializing it with lookup().

This potential bug was found by an experimental static analyzer 
for concurrency bugs.

Fixes: 9b1cc9f251af ("dm cache: share cache-metadata object across inactive and active DM tables")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/md/dm-cache-metadata.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/md/dm-cache-metadata.c b/drivers/md/dm-cache-metadata.c
--- a/drivers/md/dm-cache-metadata.c
+++ b/drivers/md/dm-cache-metadata.c
@@ -875,14 +875,13 @@ struct dm_cache_metadata *dm_cache_metadata_open(struct block_device *bdev,
 }
 
 void dm_cache_metadata_close(struct dm_cache_metadata *cmd)
 {
-	if (refcount_dec_and_test(&cmd->ref_count)) {
-		mutex_lock(&table_lock);
+	if (refcount_dec_and_mutex_lock(&cmd->ref_count, &table_lock)) {
 		list_del(&cmd->list);
 		mutex_unlock(&table_lock);
 
 		if (!cmd->fail_io)
 			__destroy_persistent_data_objects(cmd, true);
 		kfree(cmd);
 	}
 }
-- 
2.46.0

