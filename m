Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798062642;
	b=EepyIEY7Wtzquf/ZY3So+ubPszftg0ljU0v80DBiYs4IjqVtyqY9qTLSEN0bo7UAHV4+
	 IyIaBdg4eePG9JZcTpV8KasejAeEXVWzlUO3oK3fukCPWoeMFHp5w4OgcDbboG+8+m3Kw
	 z1E7WaUY4QddBNHlsLzbEEMZKFj6UKUAhA0Yw7zdxIG60PWG5fuHIG1uaLQio7jYr8DCg
	 bclCQkNGNBtbQ3giLrxaVi2nsvJQ8C8ASZNPgWDcK92xZSf2v80fZdjpoYlCRo/2n1F3a
	 1RPSRNjChF72CLwauQWqkavl5eEs0uYUAjunsp9N8RYVGXloUAJ5nUyUEE6bJg995gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062642;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=12zKn4hd+Ge+okIrb5ecgSvPfsPBIRAZzAAkBTfJc1w=;
	b=tlbBPNlG2zmYNup3iG3u1GK67s4ftyIbJr+qGSVjSTtNFVWQiqwKaxlr4V1bfnpbscZi
	 vhfZpQlONo1mjXr8rJY613E78Yg/o9HzNmtnhQZzjgoGer3MuHPzfZJ6uVWXR/xEjy/5B
	 gBKNp/ctTMixdRwbGV1eSec5EtKotouhMUS5ZAtgZIGxtZGOCDsXxFJRwRblB1NqWaPRf
	 4QlZAtI2NALonyFRMCq4716P3eqUJO9W+zCbZcZQ7bCloA/ZhMMoBow/uDqstQOKVCqzR
	 ubFdZwc7c9Nky2WudjAMeI2H/zIs6tv3odyZOBU9siSWtel9XE2D6WABPo14RZ1UkVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=W0NErckj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C2A606A31A
	for <dm-devel@lists.linux.dev>; Wed, 23 Dec 2026 21:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=W0NErckj
ARC-Seal: i=1; a=rsa-sha256; t=1798062635; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=l4MqQN78vO2K8nfQiA9UwTLf+WaJFcYM7rFUqxBvpBnNgy9BgmlQVKbXrodmWQnYoLNO8wdqVa5n5ObKSuUnIhB2Utzb8WqOPELZVfw8uZRsSwJorcNCEiWe/ErdqqtqVukB3q1GDNt7J5VSC2n+u3jg2sJXOjB4nIGPqu4qaFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798062635; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=12zKn4hd+Ge+okIrb5ecgSvPfsPBIRAZzAAkBTfJc1w=; 
	b=gwe/NFT+kvKmg6coKCTu5YVdzrbNF3a3p5tGO3MlO3385G7nyiGXbL7pbG2stMmU38qTxn/o5cKN1HwUB7nRYZOhqbBpOPm3tPp67dTLw5un9o/+T9Gbm/pwgYsAjUuRFJoCsCOYSfxFj/aR0M0mcGd6w4eWnTtJZ7/YTBuJoaw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=W0NErckjxmb1BJauvopBEa24xw4RpmRn/Jr2urV8HtjiFLJC1TNSdADRmp2QSU9uy9ACUnSX0a7rPig3A0/bx8BijFxrUwBMt+s59vnZ1JniO0sIQ7OXl3Y0xzWF4BD9dalWnIiZHuSU/8bUyRJz4SWi5Vt0ZcRON8xvn92rXsU=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=12zKn4hd+Ge+okIrb5ecgSvPfsPBIRAZzAAkBTfJc1w=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798062632757649.6201851222598;
	Wed, 23 Dec 2026 13:50:32 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Milan Broz <gmazyland@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] crypto: Remove the obsolete block ciphers
Date: Wed, 23 Dec 2026 13:50:30 -0800
Message-ID: <20261223215030.73433-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223212757.GK6642@quark>
References: <20261223212757.GK6642@quark>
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

On Wed, Dec 23, 2026 at 01:27:57PM -0800, Eric Biggers wrote:

> The odd thing about that case is that it seems to actually want a 64-bit
> bijection, which lib/crypto/ doesn't offer a modern primitive for since
> it's quite a rare use case that modern primitives generally don't
> support at all.  It might be okay to switch to the SipHash PRF and
> accept the collision risk, similar to %p pointer hashing.  If not, I
> think the main alternative would be a PRP built on top of SipHash using
> a Feistel network (but that might not be worth the churn over simply
> leaving the local XTEA code).

I looked into it. I think the lock owner IDs should stay unique. If we
switch to the SipHash PRF, IMO the small possibility of collision is
still a regression.

A Feistel network would keep them unique but I agree with you it is not
worth the churn. I will leave the XTEA code in FUSE as it is.

Thanks
Laveesh
