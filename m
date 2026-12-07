Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607784;
	b=L5t7P0GkJXGiEB61Ymf11l2p99TG0huwEjO+gGCzBkH4MwOtwj6eU0/sXM+83ivd8o2l
	 T3SDOLxuV8iXfUdr1FD56gmADhCmcfL46bvB5nHn3zegJM2vHkmq+eHwWyykZYtiLJ9cB
	 MQqpNhO+6t9+fU1BSq312sdU9Fxbrmo+oHo+SblV5TwonFXN/sn6m/YFlOvpQhkFs0lgP
	 mODYzvh9dA+oRZP+sJWjFKBNRSPvsGYw2Zmk6Dr1Zx+fzOk3T+fFCWh8S6VCloRX/Afwd
	 mSILdHEsEhGR1oGimuiZRQxTGUY4GJXRoHG6ZB/hpDavQx9OAhhe2UIFrCorDD2s6rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607784;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BANM7GKNKaYeQLImuzMlbDmISPRV3JgmSHFF4G88rRI=;
	b=5U793PIA7bai0VEDz2hS/m2gLQ5jymD6qvmu0EvvMMUPWY4C3WhZClfKFuA/3E7YnQtl
	 6l833DYMtPCelLn40uv64vhhg9cpTCcqW0OFSnE1Je6GTqauorUbRJkT8VGmpnuHctDc/
	 9cr04zYwZMaSbg6N1Cg+5plWPVWocTrHEhay3GwOjvAI5L+UWP0uC9F0OcK95JYZjjSWI
	 Oovw4/8ImMe5hz0ASCo2aiIiU8ojeT483CRTHgt8UC5jFxkO030TTHz4JN7eDEKkuNb2h
	 CZT8c//M8f4d8nzkU0cwZtOZXWZ7bczCxqpvFtDKyVxGuq3XuiE6Ti1c0MnJTWTzOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3064MKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A3F1F606A31F;
	Mon,  7 Dec 2026 01:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3064MKk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A93A21F00A07;
	Mon,  7 Dec 2026 01:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607784;
	bh=BANM7GKNKaYeQLImuzMlbDmISPRV3JgmSHFF4G88rRI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D3064MKkgPrEAlaU2So2JiUk69TfMN1bBMHEof6LAqC0TnRV6SRO2NUFkzPHm/6CG
	 k+0VElheCEIZJXsZXkDOf0t+t5FfXI1QUFevRMOJH/ptr5BxNT15EBBnLkYkMFtOCG
	 gp8xf5YZeJ+97Dyd8farctGmHZe0uy3InEin3O+BQWTGFPatn8AfEz4UI+XRj/8gqw
	 zQ+S7KdtBbv3DI7n7/Xx5iLrh88ZAMWw7XGjkmwZn1jsXrSPsq8DW+G/iX02z3oOdg
	 PuV63RYj4/DFCOURYqZ6JMaci0BXkxLq0G6c1htaq0+FZVPBZ/iAYiENWRq+OXIzQT
	 hc1/OXOc0+Vlg==
Date: Mon, 7 Dec 2026 03:43:00 +0200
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
Subject: Re: [PATCH v6 10/18] tpm: Export tpm2_create_primary()
Message-ID: <axYPJFZOm2Rb-LHi@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
 <20261128215621.2253928-11-jarkko@kernel.org>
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
In-Reply-To: <20261128215621.2253928-11-jarkko@kernel.org>

On Sat, Nov 28, 2026 at 11:56:12PM +0200, Jarkko Sakkinen wrote:
> Move tpm2_create_primary() outside CONFIG_TCG_TPM2_HMAC and export it for
> callers such as trusted keys.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

I investigated policy blob loading and PoC'd implementation.

I used tpm2-policy-language and tpm2-tpmkey Rust crates as my main
reference while implementing the PoC, and they are my own
implementations from the past.

As probably obvious, the PoC implementation supports only a proper
subset from all TPM2 policy commands.

It requires patch 01-10 from this patch set (up to this patch).

They don't carry the weight of existential proof as it is already
a feature that is half-exposed but not fully finished.

Br, Jarkko
