Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903027;
	b=1ZuILWZz/FFgrgJ4L35nBXh68bh3npD26E9td4zUmdlJEZDzOAilvvvg6fFpa7FSZiLh
	 u/Sa4iAkW/eBPBiW8y8d0J9a7QQugUM/9hFnxaB/MXz+SAxLEaSUHg/3R5NEbhSc6cB6e
	 XKRvWczH/af5A4aCapt6NhSznj8B48B6cq/gWBRq74F8WzRTxMzP39oaAY4UDOzzpRQH9
	 ujkb2glUKs6kgt+2uU9/h+0jchfHvwcXTAebDikVuDaRqWlVpxlDVDxpaLWKpbOJadSUX
	 3FX7NSALRmERXqjAzhWSyPNCKYRycND4p8AuXbacx/g7KsgkkoMdvMMDuBLx42Hh/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0C1J3Yo4LK3xrHtS9mw2s3inRXtAeEdwhOFOurWOo4Y=;
	b=23GABGcxe40fAUZNGFY+QDsSUBe4ylZZh+wxngOcnAfyOJjNOrzWfd30Ww1pyFC2JeBQ
	 2A+oJyotvDfyPW3XDquqv/0t5DZtnE5pmRAbQQqg8ljhdAhLZcC9hLegmCcFtU1v+wC0V
	 rkmcVVh5JgDvelaKCgNiv4PIiOyV7f6HTfDg+bIULJElZcJlvLdcxz7LaBmhAEYpXTeGS
	 vWB//ugZzM5ADDABae6e7Wx5M+8azbEwgeJGlBQnUZo8siKO2o5lX4TcRtQ0CA5mbUxOA
	 w5bDx76F/z9VfHjcVMCdNtmgzxOH+3ghxOdUSIzoftTFS45dnU30X8ioqfth8CZjCug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+yp+mzA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 393E6606A31C;
	Sat, 28 Nov 2026 21:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+yp+mzA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 287F61F00893;
	Sat, 28 Nov 2026 21:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903026;
	bh=0C1J3Yo4LK3xrHtS9mw2s3inRXtAeEdwhOFOurWOo4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l+yp+mzAkfBYajmDpNF5Pcv+TQbIcD71eHaAB49YaImyB57mkcYYBfM/ozIlNOZ6n
	 4BYAKixUjzQBd1/xSEI83A7/bT2czBQmPCDSrgYtDvdOtrELHrZeu0sW9nPKabXz8W
	 RSGrfGEgcjslZbpEEVZOr0CKQSCje+yrqah/rLMv9J6avgarYXznAHwBGCKsubaHQG
	 /dJsRrr9go7U5q0ThYA5PXnQBhbG2H33/4L2SCwcm7Kpx78wSdK5EbtTls2BTNQU2u
	 LXWiyy6jILsP+/N70IjBakqpauXJ1cqIGtHIzpsO082uHgsBBl1/uW2x1+SUDlZPqi
	 ABfS479A4MrCA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	dm-devel@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Alasdair Kergon <agk@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	David Laight <david.laight.linux@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	James Prestwood <prestwoj@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Lukas Wunner <lukas@wunner.de>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v6 08/18] KEYS: trusted: Allow ASN.1 TPM2 sealed data shorter than MIN_KEY_SIZE
Date: Sat, 28 Nov 2026 23:56:10 +0200
Message-ID: <20261128215621.2253928-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128215621.2253928-1-jarkko@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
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

tpm2_unseal_cmd() rejects unsealed payloads shorter than MIN_KEY_SIZE (32
bytes) with -EFAULT even when loading an ASN.1 TPMKey (OID_TPMSealedData,
2.23.133.10.1.5) blob.

While kernel-generated trusted keys ("new <keylen>") and legacy old_format
blobs are at least 32 bytes long, external TPM2 tools allow sealing any
non-empty payload up to 128 bytes.

Keep MIN_KEY_SIZE for legacy old_format blobs and accept 1..MAX_KEY_SIZE
bytes for ASN.1 TPMKey sealed blobs.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index e20e54203b83..6b4cd07176cb 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -490,8 +490,8 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	struct trusted_key_tpm *private = options->private;
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
 	struct tpm_buf *buf __free(kfree) = NULL;
+	unsigned int data_len;
 	u16 blob_name_size;
-	u16 data_len;
 	u8 *data;
 	int rc;
 
@@ -555,9 +555,11 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	rc = tpm_buf_check_hmac_response(chip, buf, rc);
 
 	if (!rc) {
+		unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
+
 		data_len = be16_to_cpup(
 			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-		if (data_len < MIN_KEY_SIZE ||  data_len > MAX_KEY_SIZE)
+		if (data_len < min_len || data_len > MAX_KEY_SIZE)
 			return -EFAULT;
 
 		if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 6 + data_len)
-- 
2.47.3

