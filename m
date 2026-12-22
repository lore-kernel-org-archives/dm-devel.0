Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943176;
	b=MwU5umEU2fTL6J1cKpm6Ee9lt1/InPvNIokYSX9pWdYkzrX1iBRjVTriWCabms1Bd1iH
	 JQI/Tufl1sqDLAEWtWMvqWzasku2NvBAMezF69hnwfcOyNyQXFHLFkC5pUukrivxrSaGH
	 ckLf7+bRy66RdqBkCLozQGWV0PoHXNYR70NLMwatJrqjvZ6wsCPQfI0jagpzFqQq9/Mph
	 hensKLPBaXlNzuXGLwrVjyl6Npt6P/e+17oXxp5teT5Yl+f1Bel02gDNTywjSAVyEJYI0
	 RXuPdR43TGZhAiZHCgPCnmxkWnEBGZnFe3LUHXEOuJ/0eT9HBPiA5QC4QYFG0JlP1gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943176;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=GEV2KTe6MtzOibTbIvtbrpteu2Q3KiyCnH7bKCe3P0M=;
	b=040XN4ral/nAQKTeAIiRHEggB6vsKhNLfgupWbImsS3MtbDOruSKiu7OblbBO6491sOL
	 OyljgTscNhuhJmuwEB6l1d3OZYySMip+P1TUqOvTSrdtCRv8gE+ACQQ4WHZLWsYnglClX
	 MsZ9+heMtg8hpJLJLlJCFClIobCi/F+L1pxtrCABxkFgiysEkVW0DitixeZT2mUUz5fIp
	 0FZy7atTnGV9kv4mxmhfIBd+Qnqgiv2Cyju5rtzINBlkesPR2RF+cpK2iWS4qseNutoe9
	 qFsnWwJlnky2pS70U2ASn6NCwrAreCgpepTj0U8OdwRCnuSmIs8xljUsGJ6Q/c3yaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=llR3dlwZ;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668CF606A333
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 12:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668CF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=llR3dlwZ
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jtvnz3YGjz5B1J6;
	Tue, 22 Dec 2026 20:39:19 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797943159;
	bh=O2i3ZVYLj+oU3E9DQ+e/0Ato+chmd7VR1bOna94N/Q8=;
	h=Date:From:To:Cc:Subject;
	b=llR3dlwZzk1UFv6JUCLo2xOeJlNcNkwS3qV0K3srf9kEEik9v/sUKSWAUlgPqhQX4
	 bRrhabOGFQ1f0dFYoaj+k3dwGE1etrzbOkMmr6CkdmUuWUCGPXQg1XIHRn5fde9oPB
	 aDjotdmzF1q6SvSdXTeP7zE6YRMQseqPwFQxrOr8pFuMnXzBoN0Vqr9gHih837FWbD
	 wijIOC9Y6F+4dvsz2mYO78dCycAnrn+BXg+BxExXoV6AhZorhHy8nvsKE/+h0MntVA
	 wkcoHtsFAbCMiGBvcBtcRGvSWA5oO7Z9K0RWsBLMJjP5tndxFkvgyCzDDlZZU2NFN9
	 Ju/XFjEtnUB7A==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BMCdHUN091242;
	Tue, 22 Dec 2026 20:39:17 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 22 Dec 2026 20:39:20 +0800 (CST)
X-Zmail-TransId: 2af96b2a6f78ffc-dd691
X-Mailer: Zmail v1.0
Message-ID: <20261222203920195MJ2ppJRoruz7alq5KEmpj@zte.com.cn>
Date: Tue, 22 Dec 2026 20:39:20 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIHY0XSBkbS12ZXJpdHk6IGNsYXJpZnkgdHJ5X3ZlcmlmeV9pbl90YXNrbGV0IGRlc2NyaXB0aW9u?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BMCdHUN091242
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 22 Dec 2026 20:39:19 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2A6F77.001/4jtvnz3YGjz5B1J6

From: Shao Mingyin <shao.mingyin@zte.com.cn>

The description of try_verify_in_tasklet implies that small reads with
cached hashes are always verified in a bottom half. It also does not
make clear how the option relates to the path taken when verification
is deferred.

Update the description so the option is the subject of the sentence and
dm-verity only tries to verify data blocks inline at I/O completion or
in softirq context. Otherwise, the data blocks are verified on a
kworker, for example when an uncached hash block or a hash mismatch
requires sleeping. Avoid implying that needing to sleep is the only
condition for deferring verification or over-documenting implementation
details that may change.

Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v4:
- Refer to the kworker execution context instead of the target's
  workqueue.
- Make the option the subject of the first sentence and say that
  dm-verity tries inline or softirq verification.
- Replace the sleep-only fallback condition with a general fallback
  statement and keep the examples without documenting implementation
  details.

v3: https://lore.kernel.org/all/202612212207010903d2ABOnVkftzTuVXaOtFR@zte.com.cn/
v2: https://lore.kernel.org/all/20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn/
v1: https://lore.kernel.org/all/2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn/

Documentation only. Checked the described paths in
drivers/md/dm-verity-target.c on next-20261221 and rendered verity.rst
with rst2html --halt=warning.

OpenAI Codex helped check the review comments against the source,
revise the documentation and commit message, and run the checks.

 Documentation/admin-guide/device-mapper/verity.rst | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
index 9e9d4b8157c0..37a193d7b8c0 100644
--- a/Documentation/admin-guide/device-mapper/verity.rst
+++ b/Documentation/admin-guide/device-mapper/verity.rst
@@ -169,9 +169,16 @@ root_hash_sig_key_desc <key_description>
     can no longer be turned off.
 
 try_verify_in_tasklet
-    If verity hashes are in cache and the IO size does not exceed the limit,
-    verify data blocks in bottom half instead of workqueue. This option can
-    reduce IO latency. The size limits can be configured via
+    For I/O within the size limit for its priority class, this option
+    causes dm-verity to try to verify data blocks inline at I/O completion
+    or in softirq context. This can reduce latency when the required
+    hash blocks are cached.
+
+    Otherwise, dm-verity verifies the data blocks on a kworker. For
+    example, it may need to read an uncached hash block or handle a
+    hash mismatch, possibly using FEC.
+
+    The size limits can be configured via
     /sys/module/dm_verity/parameters/use_bh_bytes. The four parameters
     correspond to limits for IOPRIO_CLASS_NONE, IOPRIO_CLASS_RT,
     IOPRIO_CLASS_BE and IOPRIO_CLASS_IDLE in turn.

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.27.0
