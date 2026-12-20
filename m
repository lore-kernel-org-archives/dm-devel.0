Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788878;
	b=YOwJVLEim0/Xg9QccUDaHIQigOkSmPBjqcjEZaiRhM6QsU5d4H/DhAwK2+k+NGci5mHZ
	 1TbuWiFpP0shGU9sAzj2VK3h/Uzfym0v/8NmJbMp4jVGgBqYwQkc5SLx3TP2YIqnhFZDg
	 qrG34svUEUTTNP/Hy9oavCb4YuL7n+qL2C9+iejr5YVO6PFi51k/NZtyf6r6g9eCi7K/U
	 IEW56dqypk4dcBO/3dEzrIqvpwvyQITVUprwAZw42jbK5Hca1FfsrmFbv2sK8W8I/DHIj
	 Xxx+0yqHCy58kH/CmlBtiOOFErA3q5a6WbbCiZN4Q4PjHA/hOcgcz0TJJvWyjbneBEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=92DlcrpyScWIhgro/VHegwv6HwojLRRyAcxDSa+xLIE=;
	b=wzwCR6ZuHyfC3w/XDs7jWWLlYBpK6bavLES+R04mMxVp7CCklR7Ch07f0o+AdXQVWdWG
	 D8InEjzl0AZUFTh1HYdWs4R8Sx9nSkxhOLr+aJLnW3ChghiDU8d6iMhR/vws9a7lhe9CH
	 5za2evMvfSbL0wioMqgts2z7KmMX6Kc5Fq7Jx6b6YzsgyjPhXuFo0JiDTKHQVNbWtN7T9
	 JEa/LWXwB0MXPWH/as/K/t52DPh0S1MiL80VcCwHZIRHh9ipyrQ4Xu+z38zLDaVjea78+
	 E8gr0ZJcQ0SfKtkFBNbg5m3uB//TMuNgNj4kH/zLFmhLahs4XyHGly+erInwziDL5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=VW9kq9FK;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFCD606A339
	for <dm-devel@lists.linux.dev>; Sun, 20 Dec 2026 17:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFCD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=VW9kq9FK
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jspkn5D15z5B1J4;
	Mon, 21 Dec 2026 01:47:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797788865;
	bh=KanUSkU8b0Y8FK2CL0eRBrQ5aFGwAZAYvEX1X+lvlDk=;
	h=Date:From:To:Cc:Subject;
	b=VW9kq9FK9/2j9wFd24tmu9DPBPY4z1w5498BC7fm7BWQqKY4tKKmUFl5QJTGrCrOb
	 KS3Pg27sDwpxN/u80dORkhx5I+V4NM8ZDB965eIobzJ5q+KJLFB+RZIHkqnl2gIB+B
	 NzgSSdF8cRrRw1YgZDbxKnRiVPzipstHsV1+2xkgQMkTbEq+aNuzwhY49QvoxzzJ4c
	 8Nzml6V+5Sl0JT5MNNYTzsQHaGvvy+Hdi9/1YtZGQyiG9PDQ4AG3nIqngt32oYJTIL
	 SXcXLRUlC5EdnGnWD2g7G1FdXyqSFQK6n2KS/v53CS1bzFn22WEazOWUu2GN3o2jqy
	 2CppAuVezHUAQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BKHlewi059783;
	Mon, 21 Dec 2026 01:47:40 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 21 Dec 2026 01:47:44 +0800 (CST)
X-Zmail-TransId: 2afa6b2814c0f2a-c04ce
X-Mailer: Zmail v1.0
Message-ID: <20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn>
Date: Mon, 21 Dec 2026 01:47:44 +0800 (CST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <dm-devel@lists.linux.dev>, <agk@redhat.com>, <snitzer@kernel.org>,
        <mpatocka@redhat.com>, <bmarzins@redhat.com>
Cc: <sarthakkukreti@google.com>, <ebiggers@kernel.org>, <bgeffon@google.com>,
        <stevensd@chromium.org>, <linux-kernel@vger.kernel.org>,
        <linux-doc@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyXSBkbS12ZXJpdHk6IGRvY3VtZW50IHRoZSBzY29wZSBvZiBtYXhfYWN0aXZl?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BKHlewi059783
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Mon, 21 Dec 2026 01:47:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2814C1.000/4jspkn5D15z5B1J4

From: Shao Mingyin <shao.mingyin@zte.com.cn>

Administrators can tune max_active through sysfs, but the mapped
device's disk name does not appear in the workqueue name. Show how
to find the current limit using the device's major and minor numbers.

Explain which work shares this per-CPU limit and when verification
can bypass it. Clarify the try_verify_in_tasklet description so that
it also covers inline verification and fallback on a cache miss.

Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v2:
- Show how to look up the workqueue by major:minor and account for
  changing IDs across table reloads.
- Describe the per-CPU limit on active work items, including data
  block verification and hash tree prefetch.
- Clarify when try_verify_in_tasklet can bypass the limit and when
  verification falls back to the target's workqueue.

v1: https://lore.kernel.org/all/2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn/

Tested on next-20261204 in QEMU with and without try_verify_in_tasklet.
Checked the sysfs lookup across a table reload, changed max_active and
restored it, and read from the mapped device before and after the switch.
Rendered verity.rst with rst2html --halt=warning.

OpenAI Codex helped check the review comments against the source,
revise the documentation and commit message, and run the tests.

 .../admin-guide/device-mapper/verity.rst      | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
index 9e9d4b8157c0..8669d8671795 100644
--- a/Documentation/admin-guide/device-mapper/verity.rst
+++ b/Documentation/admin-guide/device-mapper/verity.rst
@@ -169,9 +169,12 @@ root_hash_sig_key_desc <key_description>
     can no longer be turned off.

 try_verify_in_tasklet
-    If verity hashes are in cache and the IO size does not exceed the limit,
-    verify data blocks in bottom half instead of workqueue. This option can
-    reduce IO latency. The size limits can be configured via
+    For I/O within the size limit, dm-verity may verify data blocks
+    inline at I/O completion or in softirq context. This can reduce latency
+    when the required hash blocks are cached. On a cache miss, verification
+    falls back to the target's workqueue.
+
+    The size limits can be configured via
     /sys/module/dm_verity/parameters/use_bh_bytes. The four parameters
     correspond to limits for IOPRIO_CLASS_NONE, IOPRIO_CLASS_RT,
     IOPRIO_CLASS_BE and IOPRIO_CLASS_IDLE in turn.
@@ -321,6 +324,26 @@ is available at the cryptsetup project's wiki page

   https://gitlab.com/cryptsetup/cryptsetup/wikis/DMVerity

+Workqueue tuning
+================
+
+For each dm-verity target, ``max_active`` limits how many work items can
+be active per CPU on its workqueue. Data block verification and hash
+tree prefetch queued there share this limit. Verification that completes
+inline or in softirq context with ``try_verify_in_tasklet`` is outside
+this limit.
+
+With sysfs enabled, use the mapped device's major and minor numbers to
+find its workqueues. For example, to check the limits for ``dm-0``::
+
+  # dev=$(cat /sys/block/dm-0/dev)
+  # grep -H . /sys/bus/workqueue/devices/kverityd-"$dev"-*/max_active
+
+The numeric suffix can change when the target is recreated. During a
+table reload, both old and new workqueues may appear. Check the paths
+again after switching tables. To adjust the limit, write a positive
+integer to the selected ``max_active`` file.
+
 Status
 ======
 1. V (for Valid) is returned if every check performed so far was valid.

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.43.0
