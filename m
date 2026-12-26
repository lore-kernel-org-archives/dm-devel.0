Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317649;
	b=J1F0/yLXLtJ6qaKRfnH6F6ANZ4+IR4wlGYL3Is9LA1HCzIulj2rFXY+0UD+9vKwp+Jxl
	 OnVKf6HurqcLphZocLgtP/OyR11qgiP6+6FUez3KWYDAMzzlltx1pSyrACX6wdD4+qmZ9
	 MDiAQJ29+yqvbhiuD4/pNHnjmHhl8J/A0iZY/7bohwVS1bCM1hHPZH4vJw+qlVx8sHifF
	 zAadE3MnsirIMuDxOdulrFaF0YPNow5rywqPDsrlPpu9kqHosbKmXvzBA/36jO9/cyZBt
	 W57B5xEvlSNhkzEalWtKKHv07d7E8/5BBJqoaj39vChniVHjGG7mf+it0wwG3dFBQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317649;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GCsOq/NP6USrlvnL3Cae8twHR/a/RPmJKcH1QU4qFhY=;
	b=mFAlr6/96mbRb0MletgfiWvwGKpsSCX79DPSsrnId/q5uV49vigPGJU/rcl78pkkjL8M
	 SWA7cV3EIdhl14zVxXMkpBOYfHNHTUwgULhe0DaDX5rX8scTgZzEYzgJc0D1bVVIbvO5I
	 wSHWHetmAFYXlQd58NIACxCFp6S5lJVo3RlPiCVaw5Fsxaw6gqejQK5eUNMjy//YdLFUX
	 7rTJ3gY5vtFAdsI6/9WFHSSRv9KI46XgXofL6YWqPvUJ9JXtyHOtIK+8seUMQjRJlO9Zz
	 WsD5sMxdzmhEKyThFhYltljtpxsr99Bny+lZ/25HBj+1BJjrX9jJX2ZtrtDnZ0Wk2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=tN0QKan+;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (unknown [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F55606A31A
	for <dm-devel@lists.linux.dev>; Sat, 26 Dec 2026 20:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=tN0QKan+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798317644; x=1798576844;
	bh=GCsOq/NP6USrlvnL3Cae8twHR/a/RPmJKcH1QU4qFhY=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=tN0QKan+3DDIkdVeof9oJmKsRTzxowI3driH6AVjpMyVWX9aLAbDjzw2zcEe8Ad2e
	 cbJ3TKqggQ0PSPrfiijZzry/HEqPnCuuaXPrx5dWv3Z/NpLbKNlYUf/csVprK4wc3U
	 7n9DZZywpDEaqY5pZwWqk5mupCqPXSQQVAOpw+6RnIMfQmU/LLG3jsSitGXIkAmowW
	 /XE9ILO1Eo2ZZ6uBMv0uYS/yBPcoWNE9jcfZAEUi3Unbd+Ev3huoalbFroMRn+oihh
	 EIY5MTkM37coaBL4EtGXR2x4+WdVJkNZoS2mPo3iAg0wG5T4Skke1tCgkq+JhsFmjn
	 /xDjxJjml9j5Q==
X-Pm-Submission-Id: 4jxZHY2DKJz2SdPP
From: Miroslav Cimerman <mc@raidlab.org>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Josef Bacik <josef@toxicpanda.com>,
	Zach Brown <zab@zabbo.net>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dm-log-writes: keep the order of the log when the target is removed
Date: Sat, 26 Dec 2026 20:40:36 +0000
Message-ID: <20261226204036.2050534-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

log_writes_dtr() puts the writes that no flush has covered yet in front
of the blocks that the log thread still has to write. If the thread is
behind, newer writes end up in the log before older ones. A replay to a
mark can then contain writes that were issued after the mark.

Put them at the end of the list, like normal_end_io() does.

Fixes: 0e9cebe72459 ("dm: add log writes target")
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
fstests generic/455 failed this way on btrfs with a slow log device.

Reproducer, with a log device that takes 200 ms per write. Without the
patch, "second" comes before "first" in the log:

  modprobe null_blk nr_devices=0
  cd /sys/kernel/config/nullb
  for d in n0 n1; do
    mkdir $d; echo 1 > $d/memory_backed; echo 64 > $d/size
    echo 1 > $d/power
  done
  dmsetup create slow --table "0 131072 delay /dev/n1 0 0 /dev/n1 0 200"
  dmsetup create log --table "0 131072 log-writes /dev/n0 /dev/mapper/slow"
  for i in $(seq 10); do dmsetup message log 0 mark mark$i; done
  echo first | dd of=/dev/mapper/log oflag=direct conv=sync,fsync
  echo second | dd of=/dev/mapper/log oflag=direct conv=sync
  dmsetup remove log
  grep -abo -e first -e second /dev/n1

 drivers/md/dm-log-writes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-log-writes.c b/drivers/md/dm-log-writes.c
index 982a240f031c..ecafc561b1fb 100644
--- a/drivers/md/dm-log-writes.c
+++ b/drivers/md/dm-log-writes.c
@@ -617,7 +617,7 @@ static void log_writes_dtr(struct dm_target *ti)
 	struct log_writes_c *lc = ti->private;
 
 	spin_lock_irq(&lc->blocks_lock);
-	list_splice_init(&lc->unflushed_blocks, &lc->logging_blocks);
+	list_splice_tail_init(&lc->unflushed_blocks, &lc->logging_blocks);
 	spin_unlock_irq(&lc->blocks_lock);
 
 	/*

base-commit: ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe
-- 
2.53.0

