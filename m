Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328076;
	b=zVStCtm0Ers1/DSFxjjzSRtWhxkFqpT6OeN26b47b+HW9smHb/0iULef2yRAOAFeJBA4
	 /mQjzdUXUTt8e23tnDhJZ4qGJFbIpRtQr8iNsvdTAeeW3UtrZhG9fyUGZ5zNUM8sXCd/+
	 Wk28hLthuAFgvNmg6Hzygvifo8dNquflve9Kpo5doj0bRjL1Cd2TXe4HhbhAVdeOEOjeV
	 bCPFtef6RaJ3Vukex1uUVqO8VBmJ88tA5Qth1J0k6zsjDE4zdnDdOK4Sk6ykKWees/wbK
	 orrZPrsE68x5G6tb78RP176UNWM/zZMy2uzKts0sHjfWBRqViOAWuOSeo6o5u1zgR7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328076;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IPvzbaQ82FZvBnWWz2gAglOm7ybVqOcosEHr4PUQfiQ=;
	b=Coh+42PVjhtcQV8o2UA+cuohBc9cfrpdK5Iswh76cYrY6W6DExAKpgW1xuAFzsSsTraD
	 uVJ14iohB8cQNG4M43ZW+xJ5jBCCOD50hYE/5UOjJ5U1euUVJ5vjcWcDzM/h/NYzf6wNr
	 P9MKwba0dmVU2Vq+J2d6vDlSKHrVXevXhTJUOOaym/2wQTg0bKp9ZgtOXhzLPSWJis3Y2
	 2kpGSQRRL+MD58wq04r/S6YbYoijUAgzHPwoa41R1BHW9p6JnWMwOoHlk41H/d2cTQkQi
	 Lq4xwuD9YYK304dUTdYofAazXNvvZJuS9H7p35lJmiacG0h6vPIrJrqLIG6NH3FAf8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uAiX1eo8;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A46060A3832
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 09:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A46060A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uAiX1eo8
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797328067; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=IPvzbaQ82FZvBnWWz2gAglOm7ybVqOcosEHr4PUQfiQ=;
	b=uAiX1eo8ZNRNHddvQlOH06IK2hY0OchdDFx8EptKMvt4TLQk/kw7CnXZ83nTFFAYz8d/SNS++MFJu7VB+7XVdxDuQjrUu7pcqJrcjAmHKZw2BQs2a6qkDabLKsdV8h9x8BtoObVPnbWCMU6mawRZhWOHnQPBvAdKq3omanDR3Z0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHPZNOR_1797328065;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPZNOR_1797328065 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 17:47:45 +0800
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
Subject: [PATCH 6.6.y 13/17] dm-raid: Fix WARN_ON_ONCE check for sync_thread in raid_resume
Date: Tue, 15 Dec 2026 17:47:33 +0800
Message-Id: <20261215094737.97638-14-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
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

From: Benjamin Marzinski <bmarzins@redhat.com>

[ Upstream commit 3199a34bfaf7561410e0be1e33a61eba870768fc ]

rm-raid devices will occasionally trigger the following warning when
being resumed after a table load because DM_RECOVERY_RUNNING is set:

WARNING: CPU: 7 PID: 5660 at drivers/md/dm-raid.c:4105 raid_resume+0xee/0x100 [dm_raid]

The failing check is:
WARN_ON_ONCE(test_bit(MD_RECOVERY_RUNNING, &mddev->recovery));

This check is designed to make sure that the sync thread isn't
registered, but md_check_recovery can set MD_RECOVERY_RUNNING without
the sync_thread ever getting registered. Instead of checking if
MD_RECOVERY_RUNNING is set, check if sync_thread is non-NULL.

Fixes: 16c4770c75b1 ("dm-raid: really frozen sync_thread during suspend")
Suggested-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
Reviewed-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>

Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/dm-raid.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
index b569ed48293a..f202d56b37af 100644
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -4104,10 +4104,11 @@ static void raid_resume(struct dm_target *ti)
 		if (mddev->delta_disks < 0)
 			rs_set_capacity(rs);
 
+		mddev_lock_nointr(mddev);
 		WARN_ON_ONCE(!test_bit(MD_RECOVERY_FROZEN, &mddev->recovery));
-		WARN_ON_ONCE(test_bit(MD_RECOVERY_RUNNING, &mddev->recovery));
+		WARN_ON_ONCE(rcu_dereference_protected(mddev->sync_thread,
+						       lockdep_is_held(&mddev->reconfig_mutex)));
 		clear_bit(RT_FLAG_RS_FROZEN, &rs->runtime_flags);
-		mddev_lock_nointr(mddev);
 		mddev->ro = 0;
 		mddev->in_sync = 0;
 		md_unfrozen_sync_thread(mddev);
-- 
2.19.1.6.gb485710b

