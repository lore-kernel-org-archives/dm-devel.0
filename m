Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798060222;
	b=0elsJF3/H7ekEx0fEQyYBYgnTXcc7h53p1BW6b4rfBl6qDBrSJUpbW4TCdF8svfE2dse
	 kxR8AZ4mKTW/2TyT2pqC/ZDEK+yR7R/NaWuoygSckbzAq165iFtj2iEXHfaoMy+6NnM3Z
	 L28/8SW6/oXVxyMA7ujERVcWXDqtd6ADQK5szanaThCErM56lsq82np2WNCkV96DoD4LP
	 RRLE+2FX3LNi1ZZvvjNDewzIHFtxoyZR/fJuellMA5fNTBG/Gnz/D003ptKtYkY6TYyTq
	 mZScfmqXR1hn4wler+nwXLqapIkul6zQVgX6UM5bupo+bKfqnsV9RhHWvGY7t/OCIag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060222;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=UdRuY9N1y+VXiL6QRwy68nI9n1shKNIqLH80l7JBVi8=;
	b=gKSmZiLAom460rV3kfmfiRxVTQqUu5RrbJkv09d9SnIv0f+jKTn38lHik4x/K6QSGHuI
	 mlnhJOQp15hxNCggl5StBrT+fm06sVwV6j+txQtkvq95iAx/HD7LMVKG4kiUhN+KoKVw+
	 4EEQ89AxOmPSI2PwT45ZX6z1LvcNInlLJO6udSaGLihznNeWBmneY9uqayrHQgs4FhOIv
	 zvkSW9OXSjL1aDxk6r3roEnXq7nNMPIoAWI5Ap87XvvF4xFXiQMVRPsqX0XUvo0shN78y
	 JytMBvY9IoQW/EZ4cNWEzzAtkPcG2InUSpnZBxLXYOfY/rnNAM/mTajvWhSACLjrwag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=E41LGMS0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335CA606A334
	for <dm-devel@lists.linux.dev>; Wed, 23 Dec 2026 21:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=E41LGMS0
ARC-Seal: i=1; a=rsa-sha256; t=1798060215; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Ea1GS2UHfXe+yirCCGbVvucsUW24zFyR9jGVtf/oATbpjSeDEr3FIItZZnsqBx0GO/kh0fzo1I9w5fRwHsbgGq+RU86x+vuMV/OiEehMWQjzRwXIa2Px7EZY6eK42SUmrkjhD2B2AkvLRkcJtVR4ixo5YoTDxFgdTGPuWHVv2cI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798060215; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=UdRuY9N1y+VXiL6QRwy68nI9n1shKNIqLH80l7JBVi8=; 
	b=khXbirP6OQnNSnHTqKHwk9DaysJ2G37mq8Hh03MGjG3/aB/zqEHiU7FEJ6INcemC8WbZ3OvbJKQI3QqtHUKbxY+PaNUpQ4CmA3z3svH9T/133mBbGvq/1lcuYIOdExuT7yp8cq2M3brrpmZ38cLIwqv9IX+zuR1DIwusEsFd+Es=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=E41LGMS0ULEpGYKmIt7U11/iN3Nfz/L48BqwKZZkvQBVBWSnccLjjNLtPmYBno7OK23utuag9v7YnWSVlFjDzdps+covkfMUG1ImGbPmPgwyil7YZ1cya9F51xMIJh5JkZvuqSNN4EZVPBHMkeVp+RL7W1QHJwzoAd+4QmpAxvk=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=UdRuY9N1y+VXiL6QRwy68nI9n1shKNIqLH80l7JBVi8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798060213047325.5191645413306;
	Wed, 23 Dec 2026 13:10:13 -0800 (PST)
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
Date: Wed, 23 Dec 2026 13:10:08 -0800
Message-ID: <20261223211008.71032-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223205249.GH6642@quark>
References: <20261223205249.GH6642@quark>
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

Thanks for the quick review.

On Wed, Dec 23, 2026 at 12:52:49PM -0800, Eric Biggers wrote:

> This seems to have been sent out against cryptodev/master.  We
> are in the merge window now, so it will need to be rebased against
> mainline and resent.  No hurry, since it cannot be applied until after
> v7.5-rc1 anyway.

I will rebase once v7.5-rc1 is out. I'll address all the feedback in v2.

> Commit 1 mentions that the cipher was marked as obsolete since September
> 2020, but the other commits don't mention that even though it applies to
> them too.  I think it would be worth mentioning in all of them.

I hear you. The reason I mentioned it in patch 1 is because I had found
one report of that cipher (Anubis) in 2023. So, I provided the date when
it was marked obsolete to provide full context.
I agree it would be helpful to provide that date in each patch though.

> Interestingly, I found an use of XTEA in fs/fuse/file.c, but it uses a
> local implementation so it is unaffected by this series.  (No surprise
> there -- there are many examples of people avoiding the crypto API due
> to it being unreliable and difficult to use.)  That code is outdated of
> course, and it probably should be replaced with SipHash.

I will look into it as a separate patch.

Thanks
Laveesh
