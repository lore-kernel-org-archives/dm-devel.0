Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903000;
	b=m3nobRhGbAJ50dbpgVD9YknFCqqp8RnPY/AOMb0La8l48cmzPbOeqZp0jJCgUOUxRQ4S
	 pJFmLjoZkLPSXN5Y9XZBWYSIU0QKC07L1nM8iPGKvS/y7NAOR8SchqAyEjj8BYWSltasW
	 veSMLnyVsXUV+mJKWi6x63AQiyMHKbTAwTY8EB0NgET1qgrWhbvdMAG8IQQkUtI2EBtO9
	 QWgTxRfzm3PdA14P8+q8hk12Xx7CVmOQNmkHHwD0E+QrMFhAo/IzN1+PSzrR7o5HP7fKc
	 nq2IjFPOfZdY6exCrPGflf+sEpKQnip7JlCxes1hjtBLA2hTEr+gz8Lh45sY2vhkH6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zznQ3eIIt4MXzH550xMn/VqtHsMWKy2RUWA2dY4XBXs=;
	b=u7nTWWFJYR74ddU0OxQQK14yCy6YNYur3aarQjn7hytkszgJdkNR/EOafwV1XrMX2XSY
	 m6b/1R/b896EUHqpLJ5Bu7JlTkgCNbZTPi1e/pf53Zh3V38m/+cz8o/IIcSVIlSxJxBkT
	 +Jo25nZRGKKgH693iti9sv4OhHEkpTLRsJcgO/u0ovGz9D6LeSdsJ+sshy+0nYhH+/U5M
	 OEqUgR5RH/Fl0mhHyorVqRV53KZlcurL3Z35f85jByCgTmtYDLiJQJilFE9vSpl4bBFsh
	 KvJUgS7b0TUhS3VdLLKYtdpej/tHbn/nxYtb+tZsg9VnjuC15YHV4/mjkPW9H9Ttv5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKzf9MRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 633C0606A321;
	Sat, 28 Nov 2026 21:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKzf9MRk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 48B5B1F000C1;
	Sat, 28 Nov 2026 21:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903000;
	bh=zznQ3eIIt4MXzH550xMn/VqtHsMWKy2RUWA2dY4XBXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bKzf9MRkldOasmgW+nSn0lzJN+d6rEWiqfgDpvhtIAetRE97ty88KV0eFn+GHVWWh
	 arlVxuvhX8wrm4MuMZOsbVo1RBI2Ich9kOnJS3pyNgWqf8xGxObrRmDXMApaGRLb2E
	 Nn0LTip7fOXLgnqJJylOY8B867KEyqMw0YqYGUoTN/Jf1pXa/nJI+TV//ZrEBkMT1g
	 6UJq4Ocxlcln0TMp2hYGXePZGCXNyixXlBe2biCao3iQzIRnwPLmSrLak/NdV7YwHA
	 yXPsrookzTuBLOG2TLW0HlbCtpHafNqt0aIRbvacyTQzr1ktwkg55DHtqejpyr/H8F
	 p8KwsW1p+GzOA==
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
	Sumit Garg <sumit.garg@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v6 01/18] KEYS: trusted: Validate public_len before reading key attributes
Date: Sat, 28 Nov 2026 23:56:03 +0200
Message-ID: <20261128215621.2253928-2-jarkko@kernel.org>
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

tpm2_load_cmd() reads the 32-bit objectAttributes field at pub + 4
without checking that public_len is at least 8 bytes. Reject blobs with
public_len < 8 before dereferencing pub + 4.

Cc: stable@vger.kernel.org
Fixes: e5fb5d2c5a03 ("security: keys: trusted: Make sealed key properly interoperable")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..621f8ffba17e 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -425,6 +425,9 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (private_len + 2 + public_len + 2 > blob_len)
 		return -E2BIG;
 
+	if (public_len < 8)
+		return -EINVAL;
+
 	pub = blob + 2 + private_len + 2;
 	/* key attributes are always at offset 4 */
 	attrs = get_unaligned_be32(pub + 4);
-- 
2.47.3

