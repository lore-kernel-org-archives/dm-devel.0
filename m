Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946501;
	b=FGDTY1x5r4lVGw8ejOhFllR2Viysl/5gvdm+gI7D7kp6cfHE0k/XcTjjW+RJpel73vRL
	 Z5QctQ6FYduA7dQHk1nnQ4XAAW9jI7Kz8XTcewGhSUX1EkmTZ6v2/ODRzqU6AH8qfCgv0
	 CLYJy8HnVbXhna/egsoJwgZbN6YwjiEwSZ5kA2NtcvqTLlL5s8JjASamHVd9S/9DF2h4a
	 nmTjk/aSyot8zrxTCxPB22Cnc+naeAz9sTiggAsx28MRIp00AP2bnvrNCf0+7e8d1t0q2
	 MRc1rdYUK4vPi92rjr3Qmw9OyJXSWd1P7hnLKxCGPUGw0ud2C4U3bdOA0IBbiROLfdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946501;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6L/+DBAa/13L5qnfPZmec6ku/xcrW3yTQYdZ3+quVTI=;
	b=Koy0dGvsda6eWkPEocYHEdsBaVdgkx76fOZbM5R7zdcsyyz9PQtEtYFHyDuiJiJgzL3i
	 8f4Q6dDibOEZZRxofhXl7zpm1r9O0reJwhcg0RF5uBkVXR4+gjBMzAX7iXnmtFEix7r2I
	 pYmcfEpr6XoMsSd05NnU3DDDQTzc/QJCgov2jq9EOT1IIYviiHPsmHnI3Crz6DjexBmfg
	 Ui9ED5wTVPCrkB3Ju19so7gtEbwveMt+SaofYHvZ868alXezvOxAewHNv2VdV1WwULpl/
	 um6KIM/dcluQOiJCnLrQSUq/lWi1/ZeB1M6o27QgZxrRPimks/hHhmw0lSuhaPyUtrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l72D+Twt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 02822606A325;
	Thu, 10 Dec 2026 23:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l72D+Twt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0970A1F00936;
	Thu, 10 Dec 2026 23:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946500;
	bh=6L/+DBAa/13L5qnfPZmec6ku/xcrW3yTQYdZ3+quVTI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l72D+TwtPcBKlWU4kpQy6OnMJzKjFvMBCL7x4X/sNUUZZdtwftHKr5LR+ullyYIIh
	 iL/YLBCuq2pqaGRecFcCYGk6qqsK0yquMcmpuJZR8NkAk33QW5yV/r7zqFUxqP55LU
	 ELV8thK6i0V9eyt+d6mgnDTZDEiGHZhCfJB+JD1BiYT4SqgnXkh5hNnQEjsWSoDaD7
	 kRzL8G7sgACge8Y35DEvRANNkdltEQl/XLZum6WGESENLBb4/1sv0MfRZVwjj4OZJO
	 XDleJfK4tYpr2ijrxcanztcQa0fRiQDnqADUewMV/tMGf7EuqO8KaMTkHadte31uqN
	 N7VnnNlOz8Q6w==
Date: Fri, 11 Dec 2026 01:48:17 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: dm-devel@lists.linux.dev, linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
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
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	James Prestwood <prestwoj@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v5 00/17] KEYS: trusted: asymmetric keys
Message-ID: <axs6QXVIPI0ufxoC@kernel.org>
References: <20261127055602.2357884-1-jarkko@kernel.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127055602.2357884-1-jarkko@kernel.org>

On Fri, Nov 27, 2026 at 07:55:45AM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> Extend TPM 2.0 trusted keys to load ASN.1 TPMKey [1] asymmetric keys
> (OID_TPMLoadableKey, 2.23.133.10.1.3) and expose keyctl pkey-operations
> directly on key_type_trusted. In addition there are some TPMKey
> interoperability fixes.
> 
> I.e. this my old series with a twist: instead of introducing a separate
> subtype for asymmetric keys, factor out pkey-operations into a separate
> CONFIG_KEYCTL_PKEY-feature, and wire asymmetric operations to
> key_type_trusted.
> 
> This work was originally derived from [3], is direct offspring of [2],
> and folds in the prerequisite tpm2-sessions and tpm-buf cleanups from
> [4].
> 
> [1] https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html
> [2] https://lore.kernel.org/linux-integrity/20240520184727.22038-1-jarkko@kernel.org/
> [3] https://lore.kernel.org/all/20200518172704.29608-1-prestwoj@gmail.com/
> [4] https://lore.kernel.org/linux-integrity/20261116005105.1573016-1-jarkko@kernel.org/

This is on halt for the time being, unless there is rationale to pivot
it somewhere because:

1. I agree with Eric that there is not enough evidence of momentum.
   E.g., iwd alone is a bit too limited scope evidence.
2. It is more fruitful to refine TPMKey policies as it extends
   coverage of an already existing features, and there's a
   patch set exploring this area available.
3. James' spec will benefit the most from anchoring any possible
   disperancies, and resolving policies has the biggest impact
   on that.
4. TPM2 asymmetric operations are slow and thus it makes sense
   to limit their use only to the critical use case. I.e, to
   the use cases where we are enforced to the use them, given
   the conditions.
5. Also, trusted keys should have very selective scope in use cases,
   which are platform anchoring, block device encryption. In these use
   cases, symmetric keys are across the board better, and are
   not as quantum-exposed. And through policies they can be
   also platform-unlocked. Optimizing this area progressively
   further is to add more to their momentum.

Just wanted to write these down so that I remember them after the
holidays.

The code is still re-usable, and well tested, at least these are
worthwhile mentions:

1. ECDSA related boilerplate.
2. The whole shebang of signers for the RSA and ECDSA range of keys.

I think this was good round for asymmetric keys because it pivoted
trusted keys, and maybe even the spec, to a better direction.

Eric, I can send the PKEY patch separately, if you want.

Br, Jarkko
