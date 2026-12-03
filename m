Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316459;
	b=V3Fti+oYcUMzE7y0G/nsfJ8V+41tJtN1Dx3yPdy9uNXlKWltd7x1BN3Cxu4ipYej/Ldf
	 w2/mSaHy1YxnoH+dFBswwh3XDFZhiQd9zyToE1jFcMc8vSLIMwQjAtV+0FP9kzEj0bSI8
	 dCW1QzMmFAfwXy3/T3RawqillMokFMM094/Mi2+2ewryW9R4PqVnPg7HOaFRNgstpBGdY
	 rkIRVhCSO6uQ8+pguoAWHeIDr1QHysXB7Lci52ZmpPojTPwHwPxtulaNZTp8Ef0cRPXJr
	 SlQk27OyRAQjReqAzCNs8LPxLRiMSWl0mtwmaraQCQQmQxpn0EQAyISIoMBKr6x7knw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316459;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u16kE+gVD20jMhG76ePxu9pHa2+Z2nXTUkqP0wnA4oA=;
	b=Zrt9vrlYmamd/XbUdLDD+Pez8dYBtwsquQWjEVoNGT+90npwCJR1HHK5meVDqnaEbL2S
	 OqLhmPHu3VmJ/cQNbc3xv1nZnUumCYjfgRTQW32sm31svlZCglKu+DSz9XWFvH8dPYlFQ
	 Ouos6MjElrZhVC9dHxNgUFT5cIK6PlM7sec8gli4kQyqoAeV7ycAeXYVwdfhdkix9aBJI
	 n9YRe66EuCNBcKnFGfNQ47ZXlWJUlvaRMHpviX4GxfRe0YCxANXD96b3JisODYH10wrho
	 qJ8nQBlwLRxtoxlDNVYUgOQk8s6ADiPA5vQV6ZhZZmKwAJDEGKbFoffgGP2pNv408xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=MUrC838L;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TQWdCT9m;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5800E606A32F
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 16:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5800E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=MUrC838L;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TQWdCT9m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316450;
	bh=PWZLyOuwMUI86LsZLxUSbHa8hl+ER5+wKi0JGSl8ci8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=MUrC838LlIlyAq0vtgE+/QPI78wXfqmb9eniZ+JVapzUggokTNn0FgMxlw7BF46QW
	 06uSBIl7L9ZVlps01XL01g2uFiAmAvWDlAU6Jg0TqCcXlJpCvdjgb9S7iGlxVqh6EC
	 MJK3Ibbu5Tc/zD0+fkqTLKuTdlN8tWeDafhuKVJvDQoJLmqaa5EL2a3i4/Ac/H1B09
	 tXr1vb5WlkyCDWRrY9QQ/3pUjqqSR999YWN4qXR4d8w9JI8+cx9rK46lvNQ2kfeOpz
	 xA5B0BEXK9VGzmlQZO6zvxkqEAx8HUX/BzAnNvKIxH2VfMd2gs9AxDqOkBidU0thsp
	 Jg75iwv8yETMg==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id QcJMuwMkSfm7Yej4PWnL5Q
  for <dm-devel@lists.linux.dev>;
  Thu, 03 Dec 2026 16:47:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316450; bh=PWZLyOuwMUI86LsZLxUSbHa8hl+ER5+wKi0JGSl8ci8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=TQWdCT9m2XFw3i/8Ib9bOWrIcCWMeeReoUgSF5Fv+M526YEVw8hQ4gYLCGBQaecnn
	 MfmWdXat21biySLrq355amSHCgDVRGrehy6qu9MEoU72W3ZZpaL6pbIYBs0xR2hwFt
	 v6SyZx4R8GI/StRpg08a82hRq6mdzEdDc3mWRuTi9wODyoSdgIj7s+ykuo0Ob/W6gm
	 3rM+BLf6IGVTa0M1BWQZE9T7P02yGT0n6mrYGaF/VV/+uw96lG4yzTUFSDzkyk3i1Z
	 3Ds90EEzSgL6bxcugNbqK3AAH2yGYhLAqO1kGTNy1W0E7RZ8fF/BFesXCQfXahxCft
	 LMXcKXxFMnUTg==
X-Session-ID: Fuwzyg7zTdSrNsrv4OjC7Q
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Iwb/KoMlFqJZ+HmmFxgd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id Fuwzyg7zTdSrNsrv4OjC7Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:47:30 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Milan Broz <gmazyland@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dm crypt: validate TCW IV size
Date: Fri,  4 Dec 2026 01:47:29 +0900
Message-ID: <179614474316.1073624.12868478681785690474@skku.edu>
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

The TCW IV generator always XORs an eight-byte sector number into the IV.
It repeats the same eight bytes when the IV is wider than eight bytes, but
uses cc->iv_size - 8 as the length of that second XOR.

The capi cipher parser can pair TCW with ciphers whose IV size is outside
the eight- and sixteen-byte sizes used by the legacy TCRYPT format.  A
wider IV makes the second XOR read beyond the sector variable on the
stack:

  BUG: KASAN: stack-out-of-bounds in __crypto_xor
  Read of size 8 by task kworker/u8:0/13
  Call Trace:
   __crypto_xor (lib/crypto/utils.c:45)
   crypt_iv_tcw_gen (drivers/md/dm-crypt.c:698)
   crypt_convert (drivers/md/dm-crypt.c:1560)
   kcryptd_crypt_read_convert (drivers/md/dm-crypt.c:2164)
   process_one_work (kernel/workqueue.c:3497)

  The buggy address is at offset 40 in crypt_iv_tcw_gen(), whose frame
  has one object: [32, 40) 'sector'.

An IV narrower than eight bytes would also make the first XOR overrun the
IV buffer.  Accept only the two IV sizes supported by TCW.  The issue was
found by an LLM-guided test generator.

Fixes: ed04d98169f1 ("dm crypt: add TCW IV mode for old CBC TCRYPT containers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found while testing dm-crypt table combinations from a
research prototype.  The reproducer creates a TCW target with a capi
XChaCha20 cipher and issues a read.  With the patch target construction
rejects the unsupported IV size with -EINVAL before I/O can begin.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN); the
patch is against the device-mapper for-next tree at 2ee78e96ca18.

 drivers/md/dm-crypt.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index 010a72020803..853f6e5af7ba 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -615,6 +615,11 @@ static int crypt_iv_tcw_ctr(struct crypt_config *cc, struct dm_target *ti,
 		ti->error = "Unsupported sector size for TCW";
 		return -EINVAL;
 	}
+	if (cc->iv_size != sizeof(u64) &&
+	    cc->iv_size != TCW_WHITENING_SIZE) {
+		ti->error = "Unsupported IV size for TCW";
+		return -EINVAL;
+	}
 
 	tcw->iv_seed = kzalloc(cc->iv_size, GFP_KERNEL);
 	tcw->whitening = kzalloc(TCW_WHITENING_SIZE, GFP_KERNEL);
-- 
2.43.0

