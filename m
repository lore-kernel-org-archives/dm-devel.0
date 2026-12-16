Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415490;
	b=C6gCYVbTIWIF9xRySIVRIETcbL3+Tl2BuFS8qzF0+YJkskrdtLfvWPyhUhumaEP/2Dvu
	 LfXYGA4ZKb9NIpaxxG21xIvfuRhO+gFvH2T0hPGmJzKBuE35yn/qiKF08E6jPbfj4quOH
	 NMbtD/X6tftvRNu5KgfpiY3Ht7DGho70cHIe+ZmfXjRiGnxj20gI72Z/KMhuR6S9Rg33z
	 QyrCDwCA6pWQ02bneAVTNMLHBN14bOGlGNPzLltULDPEocpYLsUdH45S6juYtMbFVF7Un
	 GFwq5X6I9LsmAYfLL8ytiIbyihWbp4De0UntKfjdinf2cw8T6IdMR1Zf0HbaIqIpaNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415490;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MZEkZoDLK5v9IVTberCCni/X06X6EDiXSeo+ELcQg2E=;
	b=n1kzPWWxNmR6bsBifrebUapuLvb4Zrbcplm5z7fYkStz0uk928zImBMfoWPYgfJd0Uu7
	 W0XEe6WHb942lDo7E834DzWSaaz2O9XuWhsbIlewEGeJv3kLP+Zf9Wqu0UBkTH06tPsIX
	 cek7CGFh4p/hCqO5nl6qgpo4oNm7hOl/TVSLI6InmjlQ4ZrUt8/J+jESncnKGRbQPNBhe
	 dzZj7KU3uudw7kkPd/SiVPND4P0Qc1OKW+G7yVNojy6Jj/gXtyZLDVdap/MH8AR/Fu1cW
	 9tV8TlQn1jB21uL0O1jZ+utVnY2LLsxq3OKQ4Qiu2fJKn/NgHYYRB27CYuSX/KzByZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kB4zY4Io;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DE0606A685
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DE0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kB4zY4Io
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415481; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=MZEkZoDLK5v9IVTberCCni/X06X6EDiXSeo+ELcQg2E=;
	b=kB4zY4Io5LF3fovlX+yqt7xOnZqglYoM+sN74Vg3jK2RKLbjd3g0P5ueih9JRSiw2QNT7ngaUlWDaZ8eZTi8AEFGeJSAnRzgBcP/n+dVgDuoSQ3PkWdJgw+ppXnuSLjdG/ZgzEEA9KWK9GQ/vtcc/J0URzcM3PFWXym++Gk/uBU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R601e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XHXz2Ji_1797415479;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHXz2Ji_1797415479 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:04:40 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org,
	linux-raid@vger.kernel.org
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
	Sasha Levin <sashal@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	yunye.zhao@linux.alibaba.com,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yu Kuai <yukuai3@huawei.com>
Subject: [PATCH 6.6.y v2 08/19] md: don't clear MD_RECOVERY_FROZEN for new dm-raid until resume
Date: Wed, 16 Dec 2026 18:04:23 +0800
Message-Id: <fb492d9feea5bb2713c2e46ee5fa6f08ca5a3c04.1797408898.git.yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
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

From: Yu Kuai <yukuai3@huawei.com>

[ Upstream commit 2f03d0c2cd451c7ac2f317079d4ec518f0986b55 ]

After commit 9dbd1aa3a81c ("dm raid: add reshaping support to the
target") raid_ctr() will set MD_RECOVERY_FROZEN before md_run() and
expect to keep array frozen until resume. However, md_run() will clear
the flag by setting mddev->recovery to 0.

Before commit 1baae052cccd ("md: Don't ignore suspended array in
md_check_recovery()"), dm-raid actually relied on suspending to prevent
starting new sync_thread.

Fix this problem by keeping 'MD_RECOVERY_FROZEN' for dm-raid in
md_run().

Fixes: 1baae052cccd ("md: Don't ignore suspended array in md_check_recovery()")
Fixes: 9dbd1aa3a81c ("dm raid: add reshaping support to the target")
Cc: stable@vger.kernel.org # v6.7+
Signed-off-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Xiao Ni <xni@redhat.com>
Acked-by: Mike Snitzer <snitzer@kernel.org>
Signed-off-by: Song Liu <song@kernel.org>
Link: https://lore.kernel.org/r/20240305072306.2562024-2-yukuai1@huaweicloud.com

Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/md.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index d59c98e197ac..974848d42544 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -6167,7 +6167,10 @@ int md_run(struct mddev *mddev)
 			pr_warn("True protection against single-disk failure might be compromised.\n");
 	}
 
-	mddev->recovery = 0;
+	/* dm-raid expect sync_thread to be frozen until resume */
+	if (mddev->gendisk)
+		mddev->recovery = 0;
+
 	/* may be over-ridden by personality */
 	mddev->resync_max_sectors = mddev->dev_sectors;
 
-- 
2.19.1.6.gb485710b

