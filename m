Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798046981;
	b=UtywFGCnlyfz7ECRYvnQesJr7Rp0RmA6XyGdF9jxzkKhXB80YoVNHcewBdNqR9NufCz3
	 19eSHPKUDlP4ogWwn+1XLe6uyf2IeTIktS9WO1LYAHRveYtA/2fuC4kI/5d+LSYjAjyNl
	 tmmLMd4Mo+Yq7efFHJpTLgx/tnQxnBGFIa6uu+M9u7aNMFV2/mvHGfYCJNmylEeOCS7jb
	 cMB3glXMGyFn5hCDksI56iohHvROE96cQQeDBYZgoFPL4QKz7ta9oyFuoD5TQpngDLzic
	 oydv5AeuikeeR8u6LuS7WTLx7FmK33dqqlRqWIJmrIo7ruGLIkbCAhx8LWnAKv/HXYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046981;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=r+/8b0sDlusNF2hj8R4RixQHVtiBx3gnC9qDqaju9Y4=;
	b=sJ00TzyeUt9UK1WVZPHGVMzCsatCDixRS6Tz0FwYvEMXdhrDUo+b7oEw+4l2YBYQVDtf
	 tbsGt24cyKKshQGBX5Kb8ln+OQl//gXDCZ//cNF5tyLqaOLnF6OMnKpIKuNs0zmUZcqWf
	 XryO3qJM4yPLmPnSpgognKi1f4SQz3Rr8Zvw7jmRKMAfZQtRT1VNuKL5eHdRCY5HSb2un
	 BDplMeatoVIbXpgcONsHrVHtg42sOR9WwMJtr3eEpT66K3vjA+8JeVy6Xa9yQoh6MbuXw
	 uJHOub+5Ei9X5K3FLEr+aF1txT7yes0F1roJSXyaqEXsC7q9376amgM6zpSehcFC4tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b="E/yps9Yf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321F5606A31F
	for <dm-devel@lists.linux.dev>; Wed, 23 Dec 2026 17:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=E/yps9Yf
ARC-Seal: i=1; a=rsa-sha256; t=1798046936; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DHpGWRPzJVP6YLEtCpqn74x8DtBuGchs96rCXnjDnZQbsrAeVfIiri9il1IL4yYfcwRrG5BaFX0Z9tWgghLQhrLze9H6xEsjmWxGb1VQf7B1NV3Bv2v9AdpCazcXfWwPgbGEG7HBfPHEVg2F4L88dUYpBVGfIIEfpn5iNFbplAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798046936; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=r+/8b0sDlusNF2hj8R4RixQHVtiBx3gnC9qDqaju9Y4=; 
	b=al0LZtCWyvQVriIh0lLCCMXpCqSufGd4X3FyxBSMZWaS+auKeISnmd2u4muRC5cxzh/CsXqdjaiV/goN3u2OC+3cuSLZk2dqbJQYBrFyzgAOkPux1CiIkMOp8fn9PXXk+NW2Q7eDDft6ypQLb7J4U/6ZGBaHd9f5/ibczhMZGvk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=E/yps9YfiKDvwIZYHJFGQyft0Coilb3bPFR/dqIOyN/Db/3j/OMyhfmt18GX2Y46WNSCSnPEGg1m4Lz6lafmGklcqPJjQPnflYlm2yvkldug1AybF2Q+bAd962ftKWsigC9YDUCt6sC/1MR59QEilklbA5pHf2SeotrFgfo51sM=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=r+/8b0sDlusNF2hj8R4RixQHVtiBx3gnC9qDqaju9Y4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798046927997999.6267752614445;
	Wed, 23 Dec 2026 09:28:47 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Milan Broz <gmazyland@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] crypto: Kconfig - Remove CRYPTO_USER_API_ENABLE_OBSOLETE
Date: Wed, 23 Dec 2026 09:28:38 -0800
Message-ID: <a0c11912836f924bd8b47d885f52c8e74af29ce7.1798010647.git.laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798010647.git.laveeshb@laveeshbansal.com>
References: <cover.1798010647.git.laveeshb@laveeshbansal.com>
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
X-ZohoMailClient: External

Nothing depends on CRYPTO_USER_API_ENABLE_OBSOLETE any more. Remove it.

Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
 crypto/Kconfig | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/crypto/Kconfig b/crypto/Kconfig
index 9874c503f2539..699e643554719 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -1250,15 +1250,6 @@ config CRYPTO_USER_API_AEAD
 
 	  See also Documentation/crypto/userspace-if.rst
 
-config CRYPTO_USER_API_ENABLE_OBSOLETE
-	bool "Obsolete cryptographic algorithms"
-	depends on CRYPTO_USER_API
-	default y
-	help
-	  Allow obsolete cryptographic algorithms to be selected that have
-	  already been phased out from internal use by the kernel, and are
-	  only useful for userspace clients that still rely on them.
-
 endmenu
 
 if !KMSAN # avoid false positives from assembly
-- 
2.43.0

